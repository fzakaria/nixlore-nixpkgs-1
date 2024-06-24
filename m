From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Mon, 24 Jun 2024 08:06:46 +0000
Message-ID: <316216.c2185871754@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2185871754
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my flake inputs for home manager with `nix flake update` and then ran `home-manager switch`.
I'm pulling Spotify from the nixpkgs `master` branch.
I checked, that it did in fact update.

command: `$ spotify`

## attempt 1: without deleting any files

```
/home/$USER/.nix-profile/bin/spotify: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/$USER/.nix-profile/bin/spotify)
/nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_SWRast version 5
failed to bind extensions

/proc/self/exe: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)

```

**Window shows no content, as per my previous comment.**

Ctrl-C causes segfault

## attempt 2: deleting cache and config

ran `rm -rf ~/.{cache,config}/spotify` first.

```
/home/alj/.nix-profile/bin/spotify: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/alj/.nix-profile/bin/spotify)
/nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_SWRast version 5
failed to bind extensions
/proc/self/exe: /nix/store/pqlfvq6nm4vq3cpd0f3wdl43wdvj958f-curl-8.8.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
^Czsh: segmentation fault (core dumped)  spotify
```

Unfortunately the same story.
**Window shows no content still.**

## my system info 
maybe this helps

```
╰─ nix-shell -p nix-info --run "nix-info -m"                                                            ─╯
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - channels(alj): `"home-manager-23.05.tar.gz, nixpkgs-master, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
╰─ wwhich spotify                                                                                       ─╯
/nix/store/zix7g4ixlkh28j3270rsy0q5p0qdfp3m-spotify-1.2.31.1205.g4d59ad7c/share/spotify/spotify

```

If there's any other information i can provide, please let me know :)
