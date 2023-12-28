From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 16:40:57 +0000
Message-ID: <276997.rc1437774961@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1437675537@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1437675537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1437774961
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share"
> +    cp -aR . "$out/share/${pname}/"
> +    cat > "$out/bin/${pname}" << EOF

I generated an environment by `nix-shell` by the following `shell.nix`:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  buildInputs = [
    git
  ];
}
```
Then I run:
```sh
nix-shell
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
cd result/bin
./maltego

WARNING: package com.apple.eawt not in java.desktop
Config File path = /home/athena/.maltego/v4.6.0/etc/maltego.conf
canonical: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
javaHome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
resource:com/paterva/maltego/java/config/jre/TestJDK.class -> /tmp/temp11568444433374921382360422723937/TestJDK.class
executing: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7/bin/java -classpath /tmp/temp11568444433374921382360422723937 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7-nixos, N/A, Linux, amd64
jdkhome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
canonical: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
javaHome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
executing: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7/bin/java -classpath /tmp/temp11568444433374921382360422723937 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7-nixos, N/A, Linux, amd64
jdkhome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
canonical: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
javaHome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
executing: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7/bin/java -classpath /tmp/temp11568444433374921382360422723937 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7-nixos, N/A, Linux, amd64
jdkhome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
canonical: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
javaHome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
executing: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7/bin/java -classpath /tmp/temp11568444433374921382360422723937 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7-nixos, N/A, Linux, amd64
jdkhome: /nix/store/r12q2z73ap6g09x815shkvsq3hsi740d-openjdk-19.0.2+7
WARNING: A terminally deprecated method in java.lang.System has been called
WARNING: System::setSecurityManager has been called by org.netbeans.TopSecurityManager (file:/nix/store/j5mihhz5nxlr89pg91ldpb15g3zldrbm-maltego-4.6.0/share/maltego/platform/lib/boot.jar)
WARNING: Please consider reporting this to the maintainers of org.netbeans.TopSecurityManager
WARNING: System::setSecurityManager will be removed in a future release
```
and it works...
![image](https://github.com/NixOS/nixpkgs/assets/83867734/563c6fc0-6b79-499a-84c4-9e3f42fcaafe)
