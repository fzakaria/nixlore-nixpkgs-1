From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgnome-keyring: Unify
Date: Sat, 22 Jun 2024 19:27:31 +0000
Message-ID: <321785.rc1649776430@nixpkgs.nixlore.dev>
In-Reply-To: <321785.rc1649750209@nixpkgs.nixlore.dev>
References: <321785@nixpkgs.nixlore.dev> <321785.rc1649750209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321785#discussion_r1649776430
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22032,7 +22032,7 @@ with pkgs;
>  
>    libglibutil = callPackage ../development/libraries/libglibutil { };
>  
> -  libgnome-keyring = callPackage ../development/libraries/libgnome-keyring { };
> +  libgnome-keyring = gnome.libgnome-keyring;

Well, one difference is that the newer version marks everything deprecated so it can cause problems if some project has deprecations disabled. But I do not expect that to happen – most consumers do not even include the headers, they just dlopen the library. And I would expect sizeable portion to be unused  – the library has been deprecated for over 10 years.

Here is the abidiff for peace of mind:

```nix
$ nix shell nixpkgs#libabigail -c abidiff /nix/store/q36nxj41f071n2m7d3xffski2q02kvfa-libgnome-keyring-2.32.0/lib/libgnome-keyring.so.0.1.1  /nix/store/dyz4bhii86r5mqinayic77yv2rbfn8fr-libgnome-keyring-3.12.0/lib/libgnome-keyring.so.0.2.0
Functions changes summary: 0 Removed, 0 Changed, 0 Added function
Variables changes summary: 0 Removed, 0 Changed, 0 Added variable
Function symbols changes summary: 0 Removed, 12 Added function symbols not referenced by debug info
Variable symbols changes summary: 0 Removed, 1 Added variable symbol not referenced by debug info

12 Added function symbols not referenced by debug info:

  [A] gnome_keyring_access_control_get_type
  [A] gnome_keyring_application_ref_get_type
  [A] gnome_keyring_attribute_get_string
  [A] gnome_keyring_attribute_get_type
  [A] gnome_keyring_attribute_get_uint32
  [A] gnome_keyring_attribute_list_get_type
  [A] gnome_keyring_attribute_list_new
  [A] gnome_keyring_attribute_list_to_glist
  [A] gnome_keyring_found_copy
  [A] gnome_keyring_found_get_type
  [A] gnome_keyring_info_get_type
  [A] gnome_keyring_item_info_get_gtype

1 Added variable symbol not referenced by debug info:

  [A] SECMEM_pool_data_v1_0
```
