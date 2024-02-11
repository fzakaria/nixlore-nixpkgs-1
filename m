From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Sun, 11 Feb 2024 22:48:52 +0000
Message-ID: <286399.rc1485681005@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1485681005
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -31,12 +28,61 @@ let
> [...]
> +      # the check failing is what we want, so don't do anything here
> +      typeFails = pkgs.runCommand "test-format-${name}" {} "touch $out";
> +      # bail with some verbose information in case the type check passes
> +      typeSucceeds = pkgs.runCommand "test-format-${name}" {
> +          passAsFile = [ "inputText" ];
> +          testName = name;
> +          # toXML seems to be the only way to stringify input that is generic over *any* data type
> +          inputText = builtins.toXML input;

Not a fan of this hack, it makes the output hard to read, e.g.:
```
The following data was used as input:

<?xml version='1.0' encoding='utf-8'?>
<expr>
  <attrs>
    <attr name="foo">
      <attrs>
        <attr name="function">
          <int value="1" />
        </attr>
      </attrs>
    </attr>
  </attrs>
</expr>
```
I believie using `toJSON` instead is fine here, because the only type it can't handle is functions, which we shouldn't get here because if the type check succeeds it should be a serialisable type, since `pkgs.formats` shouln't generally work for non-serialisable types.
