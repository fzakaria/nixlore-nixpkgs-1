From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat-full: 0.83.2 -> 0.84.0
Date: Sat, 31 May 2025 04:34:00 +0000
Message-ID: <412546.c2924248026@nixpkgs.nixlore.dev>
In-Reply-To: <412546@nixpkgs.nixlore.dev>
References: <412546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412546#issuecomment-2924248026
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to remove the update script from the passthru attribute for variants:

```patch
diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index c320215ef204..fa5d3ae07551 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -339,6 +339,7 @@ let
             dependencies,
             makeWrapperArgs,
             propagatedBuildInputs ? [ ],
+            passthru ? { },
             ...
           }:
 
@@ -369,6 +370,9 @@ let
                 "NLTK_DATA"
                 "${aider-nltk-data}"
               ];
+
+            # Remove update script for variants
+            passthru = lib.removeAttrs passthru [ "updateScript" ];
           }
         );
```

However, it doesn't seem to be working:

```sh
› nix eval .#aider-chat.passthru.updateScript
[ "/nix/store/znaachv9rcq8xrzqypdmp06hm4p2vll7-nix-update-1.11.0/bin/nix-update" "--version-regex" "^v([0-9.]+)$" ]

› nix eval .#aider-chat-full.passthru.updateScript
[ «derivation /nix/store/5k7070hycma41rfv05zg5mxn7z8hj633-update-python-libraries.drv» "/nix/store/0y17zc131i81h4dxqb0lcab0cjpaiw3b-source/pkgs/development/python-modules/aider-chat/default.nix" ]
```

Any ideas on what might be going wrong?
