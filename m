From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Wed, 06 Nov 2024 18:18:39 +0000
Message-ID: <305027.rc1831512260@nixpkgs.nixlore.dev>
In-Reply-To: <305027.patch.fb63f605c5a1@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.patch.fb63f605c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1831512260
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "The main UI for the Handheld Daemon";
> +    homepage = "https://github.com/hhd-dev/hhd-ui";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ toast ];
> +    mainProgram = "hhd-ui";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
  meta = {
    description = "UI for the Handheld Daemon";
    homepage = "https://github.com/hhd-dev/hhd-ui";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ toast ];
    mainProgram = "hhd-ui";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
