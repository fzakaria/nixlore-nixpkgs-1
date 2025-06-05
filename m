From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: ignore pre-release versions in updateScript
Date: Thu, 05 Jun 2025 17:41:00 +0000
Message-ID: <399436.rc2129538835@nixpkgs.nixlore.dev>
In-Reply-To: <399436.rc2129426471@nixpkgs.nixlore.dev>
References: <399436@nixpkgs.nixlore.dev> <399436.rc2129426471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399436#discussion_r2129538835
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -34,7 +34,11 @@ buildGoModule {
>    versionCheckProgramArg = "version";
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex=^v([\\d\\.]+)$"

It is not my expected behavior.
`[]` acts like a union of characters.
Therefore, it doesn't need a trailing dot, but it will still match if the upstream tag has one.
However, a trailing dot is not allowed in the [`git-check-ref-format` specification](https://github.com/git/git/blob/0d42fbd9a1f30c63cf0359a1c5aaa77020972f72/Documentation/git-check-ref-format.adoc?plain=1#L53).

```console
> git tag v1.2.3.
fatal: 'v1.2.3.' is not a valid tag name.
```

So, I typically use this simple regex for semver tags.
(To be precise, `.` might also work without escaping within `[]`.)
