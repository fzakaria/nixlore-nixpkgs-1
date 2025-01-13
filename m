From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/request-reviews: request codeowners from parent folders
Date: Mon, 13 Jan 2025 19:19:45 +0000
Message-ID: <373527.patch.e5495a03b2db@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527/commits/e5495a03b2db584a4884f363e0afc2c649e88ff2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, with the following OWNERS file:

/a @X
/a/b @Y

a change to /a/b would only ping @Y. After this change, both @X and @Y
are pinged.
---
 ci/request-reviews/default.nix        |   4 +-
 ci/request-reviews/get-code-owners.sh | 118 ++++++++++++++------------
 2 files changed, 65 insertions(+), 57 deletions(-)

diff --git a/ci/request-reviews/default.nix b/ci/request-reviews/default.nix
index b180d60be97c..dbf97b58d9a2 100644
--- a/ci/request-reviews/default.nix
+++ b/ci/request-reviews/default.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   makeWrapper,
   coreutils,
-  codeowners,
+  gnused,
   jq,
   curl,
   github-cli,
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation {
         --set PATH ${
           lib.makeBinPath [
             coreutils
-            codeowners
+            gnused
             jq
             curl
             github-cli
diff --git a/ci/request-reviews/get-code-owners.sh b/ci/request-reviews/get-code-owners.sh
index 13a377429b92..5e177c2491ea 100755
--- a/ci/request-reviews/get-code-owners.sh
+++ b/ci/request-reviews/get-code-owners.sh
@@ -33,62 +33,70 @@ git -C "$gitRepo" show "$baseRef":"$ownersFile" > "$tmp"/codeowners
 # Make sure to always lowercase keys to avoid duplicates with different casings
 declare -A users=()
 
-for file in "${touchedFiles[@]}"; do
-    result=$(codeowners --file "$tmp"/codeowners "$file")
-
-    # Remove the file prefix and trim the surrounding spaces
-    read -r owners <<< "${result#"$file"}"
-    if [[ "$owners" == "(unowned)" ]]; then
-        log "File $file is unowned"
-        continue
-    fi
-    log "File $file is owned by $owners"
-
-    # Split up multiple owners, separated by arbitrary amounts of spaces
-    IFS=" " read -r -a entries <<< "$owners"
-
-    for entry in "${entries[@]}"; do
-        # GitHub technically also supports Emails as code owners,
-        # but we can't easily support that, so let's not
-        if [[ ! "$entry" =~ @(.*) ]]; then
-            warn -e "\e[33mCodeowner \"$entry\" for file $file is not valid: Must start with \"@\"\e[0m" >&2
-            # Don't fail, because the PR for which this script runs can't fix it,
-            # it has to be fixed in the base branch
-            continue
-        fi
-        # The first regex match is everything after the @
-        entry=${BASH_REMATCH[1]}
-
-        if [[ "$entry" =~ (.*)/(.*) ]]; then
-            # Teams look like $org/$team
-            org=${BASH_REMATCH[1]}
-            team=${BASH_REMATCH[2]}
-
-            # Instead of requesting a review from the team itself,
-            # we request reviews from the individual users.
-            # This is because once somebody from a team reviewed the PR,
-            # the API doesn't expose that the team was already requested for a review,
-            # so we wouldn't be able to avoid rerequesting reviews
-            # without saving some some extra state somewhere
-
-            # We could also consider implementing a more advanced heuristic
-            # in the future that e.g. only pings one team member,
-            # but escalates to somebody else if that member doesn't respond in time.
-            gh api \
-                --cache=1h \
-                -H "Accept: application/vnd.github+json" \
-                -H "X-GitHub-Api-Version: 2022-11-28" \
-                "/orgs/$org/teams/$team/members" \
-                --jq '.[].login' > "$tmp/team-members"
-            readarray -t members < "$tmp/team-members"
-            log "Team $entry has these members: ${members[*]}"
-
-            for user in "${members[@]}"; do
-                users[${user,,}]=
-            done
+for path in "${touchedFiles[@]}"; do
+    while true; do
+        result="$(grep -oP "(?<=^|/)\Q$file\E\s.*$" "$tmp"/codeowners || echo "$file (unowned)")"
+
+        # Remove the file prefix and trim the surrounding spaces
+        read -r owners <<< "${result#"$file"}"
+        if [[ "$owners" == "(unowned)" ]]; then
+            log "File $file is unowned"
         else
-            # Everything else is a user
-            users[${entry,,}]=
+            log "File $file is owned by $owners"
+
+            # Split up multiple owners, separated by arbitrary amounts of spaces
+            IFS=" " read -r -a entries <<< "$owners"
+
+            for entry in "${entries[@]}"; do
+                # GitHub technically also supports Emails as code owners,
+                # but we can't easily support that, so let's not
+                if [[ ! "$entry" =~ @(.*) ]]; then
+                    warn -e "\e[33mCodeowner \"$entry\" for file $file is not valid: Must start with \"@\"\e[0m" >&2
+                    # Don't fail, because the PR for which this script runs can't fix it,
+                    # it has to be fixed in the base branch
+                    continue
+                fi
+                # The first regex match is everything after the @
+                entry=${BASH_REMATCH[1]}
+
+                if [[ "$entry" =~ (.*)/(.*) ]]; then
+                    # Teams look like $org/$team
+                    org=${BASH_REMATCH[1]}
+                    team=${BASH_REMATCH[2]}
+
+                    # Instead of requesting a review from the team itself,
+                    # we request reviews from the individual users.
+                    # This is because once somebody from a team reviewed the PR,
+                    # the API doesn't expose that the team was already requested for a review,
+                    # so we wouldn't be able to avoid rerequesting reviews
+                    # without saving some some extra state somewhere
+
+                    # We could also consider implementing a more advanced heuristic
+                    # in the future that e.g. only pings one team member,
+                    # but escalates to somebody else if that member doesn't respond in time.
+                    gh api \
+                        --cache=1h \
+                        -H "Accept: application/vnd.github+json" \
+                        -H "X-GitHub-Api-Version: 2022-11-28" \
+                        "/orgs/$org/teams/$team/members" \
+                        --jq '.[].login' > "$tmp/team-members"
+                    readarray -t members < "$tmp/team-members"
+                    log "Team $entry has these members: ${members[*]}"
+
+                    for user in "${members[@]}"; do
+                        users[${user,,}]=
+                    done
+                else
+                    # Everything else is a user
+                    users[${entry,,}]=
+                fi
+            done
+        fi
+
+        # Check all parent paths, too.
+        file="$(dirname "$file")"
+        if [[ "$file" == "." ]]; then
+            break
         fi
     done
 
