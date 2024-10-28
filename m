From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-cli: init at 1.2.2
Date: Mon, 28 Oct 2024 17:28:55 +0000
Message-ID: <351192.rc1819469522@nixpkgs.nixlore.dev>
In-Reply-To: <351192.patch.880de9943e94@nixpkgs.nixlore.dev>
References: <351192@nixpkgs.nixlore.dev> <351192.patch.880de9943e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351192#discussion_r1819469522
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tideways-cli/package.nix b/pkgs/by-name/ti/tideways-cli/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  meta = with lib; {
> +    description = "Tideways Profiler CLI";
> +    homepage = "https://tideways.com/";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "tideways";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ shyim ];
> +    platforms = [

I guess this could be replaced with something like `attrNames finalAttrs.passthru.sources` (https://noogle.dev/f/builtins/attrNames) ?
