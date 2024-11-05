From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-backup: init at 0-unstable-2023-02-24
Date: Tue, 05 Nov 2024 14:52:20 +0000
Message-ID: <293368.rc1829496769@nixpkgs.nixlore.dev>
In-Reply-To: <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev> <293368.patch.103abe50d455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368#discussion_r1829496769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-backup/package.nix b/pkgs/by-name/sp/spotify-backup/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -Dm755 spotify-backup.py $out/bin/spotify-backup
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Python script that exports all of your Spotify playlists";
> +    homepage = "https://github.com/caseychu/spotify-backup";
> +    license = licenses.mit;

```suggestion
  meta = {
    description = "Python script that exports all of your Spotify playlists";
    homepage = "https://github.com/caseychu/spotify-backup";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.xaverhimmelsbach ];
```
