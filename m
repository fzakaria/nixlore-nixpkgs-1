From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Wed, 22 Nov 2023 20:03:57 +0000
Message-ID: <263736.rc1402664095@nixpkgs.nixlore.dev>
In-Reply-To: <263736.rc1400639389@nixpkgs.nixlore.dev>
References: <263736@nixpkgs.nixlore.dev> <263736.rc1400639389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736#discussion_r1402664095
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -0,0 +1,115 @@
> [...]
> +    # The rpm/deb task definitions require a Gradle plugin which we don't
> +    # have and so the build fails. We'll simply remove them here because
> +    # they are not needed anyways.
> +    rm -rf installers/linux/universal/{rpm,deb}
> +
> +    # `/usr/bin/rsync` is invoked to copy the source tree. We don't have that.
> +    for file in $(find installers -name "build.gradle"); do
> +      substituteInPlace $file --replace "workingDir '/usr/bin'" "workingDir '.'"

I'm note sure what the question is. `rsync` is invoked during the build (see [here)](https://github.com/corretto/corretto-11/blob/develop/installers/linux/universal/tar/build.gradle#L81). I have opted to keep that but simply make sure that (the nixified) `rsync` can be invoked.
