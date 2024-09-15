From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Sun, 15 Sep 2024 18:27:55 +0000
Message-ID: <329764.rc1760246538@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1760021254@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1760021254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1760246538
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  mvnHash = "sha256-IKwpTUEE+WHl4WLkxyGvBmHo5tF9dvhkFobIZ8VAtv4=";
> +
> +  mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
> +
> +  nativeBuildInputs = [
> +    coreutils
> +    libarchive

Using it to unpack things.

I don't think I can use `tar` from stdenv because it doesn't handle `.zip` archives.

Generally I see people using `unzip` which isn't part of stdenv either. I was using that at first, but it doesn't have the option to strip nested directories.

That capability is useful since the `.zip` archive produced by the Maven assembly plugin nests all contents in another subfolder with the same name.

```
{repository}/target/sonar-scanner-6.2-SNAPSHOT.zip/
└── sonar-scanner-6.2-SNAPSHOT/
    ├── bin/
    │   ├── sonar-scanner
    │   ├── sonar-scanner-debug
    │   ├── sonar-scanner-debug.bat
    │   └── sonar-scanner.bat
    ├── conf/
    │   └── sonar-scanner.properties
    └── lib/
        └── sonar-scanner-cli-6.2-SNAPSHOT.jar
```

`bsdtar` (from `libarchive`. This program's name is a bit of a misnomer since it handles multiple archive formats) can strip this nested directory natively.

Since neither `unzip` nor `bsdtar` are part of stdenv and both support the same platforms, I went with `bsdtar` instead since it's more convenient.

I can use another archive extraction library if we're worried about dependencies or platforms (maybe `p7zip`, though I don't see a strip directories option there either).
