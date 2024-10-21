From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: cleanup old throw aliases
Date: Mon, 21 Oct 2024 17:34:55 +0000
Message-ID: <350289.rc1809228814@nixpkgs.nixlore.dev>
In-Reply-To: <350289.patch.ffa3d12fc360@nixpkgs.nixlore.dev>
References: <350289@nixpkgs.nixlore.dev> <350289.patch.ffa3d12fc360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350289#discussion_r1809228814
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -620,9 +446,7 @@ mapAliases {
>    gnome-hexgl = throw "'gnome-hexgl' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
>    gnome-passwordsafe = gnome-secrets; # added 2022-01-30
>    gnome_mplayer = throw "'gnome_mplayer' has been removed due to lack of maintenance upstream. Consider using 'celluloid' instead"; # Added 2024-09-14
> -  gnome-mpv = throw "'gnome-mpv' has been renamed to/replaced by 'celluloid'"; # Converted to throw 2023-09-10
>    gnome-resources = resources; # added 2023-12-10
> -  gnome_user_docs = throw "'gnome_user_docs' has been renamed to/replaced by 'gnome-user-docs'"; # Converted to throw 2023-09-10
>  
>    gnuradio-with-packages = gnuradio3_7.override {

This doesn't eval anymore on master.

```
       error: undefined variable 'gnuradio3_7'

       at /home/runner/work/nixpkgs/nixpkgs/pkgs/top-level/aliases.nix:451:28:

          450|
          451|   gnuradio-with-packages = gnuradio3_7.override {
             |                            ^
          452|     extraPackages = lib.attrVals [
```

`gnuradio3_7` alias was removed further down.

Edit: Actually, this failed in the PR's CI as well: https://github.com/NixOS/nixpkgs/actions/runs/11445399972/job/31842375507
