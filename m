From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sat, 03 Feb 2024 16:42:09 +0000
Message-ID: <285801.c1925386856@nixpkgs.nixlore.dev>
In-Reply-To: <285801@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#issuecomment-1925386856
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can you rename your first commit to `maintainers: add flandweber` ? PR should be renamed too, please set it `gittuf: init at 0.3.0`

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on aarch64
- [x] executables tested on aarch64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.


##### Possible improvements

##### Comments

```shell
$ gittuf clone https://github.com/gittuf/gittuf.git -b master
Error: unable to clone repository
reference not found
```

```shell
$ gittuf clone https://github.com/gittuf/gittuf.git
Error: unable to clone repository 
couldn't find remote ref "refs/gittuf/reference-state-log"
```

I don't know what's going on, is it supposed to work like that?

---
On https://gittuf.dev/ i see
> Current Status
gittuf is currently in alpha. Please do not use it in a production system or repository.
