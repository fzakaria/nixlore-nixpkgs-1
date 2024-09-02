From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/foot: fix bash script
Date: Mon, 02 Sep 2024 18:28:51 +0000
Message-ID: <339077.patch.d572c865adfa@nixpkgs.nixlore.dev>
In-Reply-To: <339077@nixpkgs.nixlore.dev>
References: <339077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339077/commits/d572c865adfa6fd4bc948fd5e5abcc044db51efe
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/bashrc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/foot/bashrc b/nixos/modules/programs/foot/bashrc
index 126f54721259..e35bc29f117b 100644
--- a/nixos/modules/programs/foot/bashrc
+++ b/nixos/modules/programs/foot/bashrc
@@ -12,16 +12,16 @@ osc7_cwd() {
     done
     printf '\e]7;file://%s%s\e\\' "${HOSTNAME}" "${encoded}"
 }
-PROMPT_COMMAND=${PROMPT_COMMAND:+$PROMPT_COMMAND; }osc7_cwd
+PROMPT_COMMAND=${PROMPT_COMMAND:+${PROMPT_COMMAND%;}; }osc7_cwd
 
 prompt_marker() {
     printf '\e]133;A\e\\'
 }
-PROMPT_COMMAND=${PROMPT_COMMAND:+$PROMPT_COMMAND; }prompt_marker
+PROMPT_COMMAND=${PROMPT_COMMAND:+${PROMPT_COMMAND%;}; }prompt_marker
 
 PS0+='\e]133;C\e\\'
 
 command_done() {
     printf '\e]133;D\e\\'
 }
-PROMPT_COMMAND=${PROMPT_COMMAND:+$PROMPT_COMMAND; }command_done
+PROMPT_COMMAND=${PROMPT_COMMAND:+${PROMPT_COMMAND%;}; }command_done
