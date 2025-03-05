From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: use vkbasalt
Date: Wed, 05 Mar 2025 14:11:00 +0000
Message-ID: <387287.rc1981483493@nixpkgs.nixlore.dev>
In-Reply-To: <387287.patch.f23fccab4f6d@nixpkgs.nixlore.dev>
References: <387287@nixpkgs.nixlore.dev> <387287.patch.f23fccab4f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387287#discussion_r1981483493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/mangojuice.vala
> ++++ b/src/mangojuice.vala
> +@@ -2566,7 +2566,7 @@ public class MangoJuice : Adw.Application {
> +     }
> + 
> +     async bool check_vkbasalt_installed_async () {
> +-        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so" };
> ++        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so", "@vkbasalt@" };

Do we really should be trying all the other paths which are always wrong on NixOS? is there harm loading the nixpkgs vkbasalt on other systems?
