From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: init at 2024-07-16
Date: Sat, 10 Aug 2024 15:14:18 +0000
Message-ID: <332273.rc1712661171@nixpkgs.nixlore.dev>
In-Reply-To: <332273.patch.f4279308f041@nixpkgs.nixlore.dev>
References: <332273@nixpkgs.nixlore.dev> <332273.patch.f4279308f041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332273#discussion_r1712661171
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    install -m755 -D elp $out/bin/elp
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An IDE-first library for the semantic analysis of Erlang code, including LSP server, linting and refactoring tools.";
> +    homepage = "https://github.com/WhatsApp/erlang-language-platform/";
> +    license = with licenses; [

using `with lib;` by itself is [discouraged](https://github.com/NixOS/nixpkgs/issues/208242)
```suggestion
  meta = {
    description = "An IDE-first library for the semantic analysis of Erlang code, including LSP server, linting and refactoring tools.";
    homepage = "https://github.com/WhatsApp/erlang-language-platform/";
    license = with lib.licenses; [
```
