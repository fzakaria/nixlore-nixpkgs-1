From: "Johan-Mi" <Johan-Mi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: prismlauncher-offline
Date: Tue, 09 Jun 2026 10:52:00 +0000
Message-ID: <377969.c4659012897@nixpkgs.nixlore.dev>
In-Reply-To: <377969@nixpkgs.nixlore.dev>
References: <377969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377969#issuecomment-4659012897
X-GitHub-Login: Johan-Mi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about the optics on this, blatantly calling itself a "cracked" launcher. If it was just a patch for prism & called "offline" patch it'd be a tiny bit easier to justify.
> 
> (Since the project has a flake and other nix files I'd recommend using it that way, or packaging in a personal [NUR](https://nur.nix-community.org/).)
> 
> cc: @NixOS/steering
> 
> LMK if I should have pinged a different group for input

A single line patch is all you need:
```diff
diff --git a/launcher/minecraft/auth/MinecraftAccount.h b/launcher/minecraft/auth/MinecraftAccount.h
index 95f76ec9a..afa7eca2b 100644
--- a/launcher/minecraft/auth/MinecraftAccount.h
+++ b/launcher/minecraft/auth/MinecraftAccount.h
@@ -116,7 +116,7 @@ class MinecraftAccount : public QObject, public Usable {
 
     AccountType accountType() const noexcept { return data.type; }
 
-    bool ownsMinecraft() const { return data.type != AccountType::Offline && data.minecraftEntitlement.ownsMinecraft; }
+    bool ownsMinecraft() const { return true; }
 
     bool hasProfile() const { return data.profileId().size() != 0; }
 
```
