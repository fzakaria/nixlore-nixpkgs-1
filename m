From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Thu, 07 Dec 2023 13:59:24 +0000
Message-ID: <267434.c1845392191@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1845392191
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicolas-goudry The bundled `git` and git-core are not subject to rpath patching. I've modified `postFixup` with the following, which corrects all those executables.

```shell
      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name git -o -name git-\* -o -name scalar -o -name \*.so\* \) ); do
        patchelf --set-rpath ${libPath}:$out/share/${pname} $file || true
      done
```      

However, this is not the final answer. It looks like `share/gitkraken/resources/app.asar.unpacked/node_modules/nodegit.node` also needs rpath patching, and the `patchelf` loop above ☝️ should do that. But it doesn't.

There is also a statically compiled version of nodegit in the same directory named `nodegit-ubuntu-18-ssl-static.node`, but I've not been able to coerce `installPhase` or `postFixup` to replace `nodegit.node` with `nodegit-ubuntu-18-ssl-static.node`
