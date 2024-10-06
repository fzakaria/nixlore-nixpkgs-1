From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sun, 06 Oct 2024 15:38:08 +0000
Message-ID: <343606.c2395482316@nixpkgs.nixlore.dev>
In-Reply-To: <343606@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#issuecomment-2395482316
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work just fine, the only thing I needed to change on my end AFAIK was the following.
Which I'm not even sure I should be playing with anyways :)

```patch
--- a/matrix/mautrix-meta.nix
+++ b/matrix/mautrix-meta.nix
@@ -19,7 +19,7 @@
       bridge.sync_direct_chat_list = true;

       # boilerplate things for messenger
-      meta.mode = "messenger";
+      network.mode = "messenger";
       appservice = {
         id = "messenger";
         bot = {
```
