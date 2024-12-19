From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 10:54:55 +0000
Message-ID: <365769.rc1891614246@nixpkgs.nixlore.dev>
In-Reply-To: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1891614246
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    # Create a wrapper script that calls the binary from libexec
> +    makeWrapper ${steam-run}/bin/steam-run $out/bin/noita-proxy \
> +      --add-flags "$out/libexec/noita-proxy-bin"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See https://github.com/NixOS/nixpkgs/issues/208242
