From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.gitlab: loosen the coupling of gitlab services to postgresql and redis
Date: Tue, 06 Feb 2024 18:50:14 +0000
Message-ID: <286532.r1866085873@nixpkgs.nixlore.dev>
In-Reply-To: <286532@nixpkgs.nixlore.dev>
References: <286532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286532#pullrequestreview-1866085873
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sounds reasonable. Sorry about the amount of separate reviews. I have apparently forgotten how to do this properly on GitHub.. Lastly, though:

The tests fail because `gitlab-config.service` isn't properly stopped before it's started again. The issue seems to be that stopping a target, in this case `gitlab.target`, is not a blocking operation. It probably had time to stop when more had to be done before `postgresql.service` could be stopped, and therefore this wasn't apparent. Adding `gitlab-config.service` to the list of units to stop before removing the database in the gitlab test solves this issue. Here's a patch:

```patch
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -419,7 +419,7 @@ in {
       gitlab.systemctl("start gitlab-backup.service")
       gitlab.wait_for_unit("gitlab-backup.service")
       gitlab.wait_for_file("${nodes.gitlab.services.gitlab.statePath}/backup/dump_gitlab_backup.tar")
-      gitlab.systemctl("stop postgresql.service gitlab.target")
+      gitlab.systemctl("stop postgresql.service gitlab-config.service gitlab.target")
       gitlab.succeed(
           "find ${nodes.gitlab.services.gitlab.statePath} -mindepth 1 -maxdepth 1 -not -name backup -execdir rm -r {} +"
       )
```
