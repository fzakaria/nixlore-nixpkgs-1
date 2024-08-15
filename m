From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 17:53:05 +0000
Message-ID: <334638.rc1718786257@nixpkgs.nixlore.dev>
In-Reply-To: <334638.rc1718164915@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev> <334638.rc1718164915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#discussion_r1718786257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -27,5 +27,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://gitlab.matrix.org/matrix-org/olm";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ tilpner oxzi ];
> +    knownVulnerabilities = [
> +      "libolm is deprecated upstream with an AES cache timing vulnerability that upstream doesn't plan to fix"

Yes, thanks for nudging me to do this. I avoided doing it because I was worried about being sufficiently neutral and describing the potential risks and trade‐offs sufficiently well, but it’s important in a situation like this. I’ve pushed a long but hopefully unbiased and informative explanation of the issues and maintenance status of the package that should let users make an informed decision. Please let me know what you think.
