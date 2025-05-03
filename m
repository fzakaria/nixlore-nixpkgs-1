From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qttranslations: bootstrap directly
Date: Sat, 03 May 2025 15:47:30 +0000
Message-ID: <403944.c2848682591@nixpkgs.nixlore.dev>
In-Reply-To: <403944@nixpkgs.nixlore.dev>
References: <403944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403944#issuecomment-2848682591
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
% nix-instantiate . -A pkgsCross.aarch64-multiplatform.pkgsBuildHost.qt6.qttranslations
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/lbrfp7cbqr04g5fhmf8m82jyfw1nac7y-qttranslations-6.9.0.drv
% nix-instantiate . -A pkgsCross.aarch64-multiplatform.pkgsBuildBuild.qt6.qttranslations
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/kdzf334vrx4765v6d645z680zlivwg5v-qttranslations-6.9.0.drv
```


After:
```
% nix-instantiate . -A pkgsCross.aarch64-multiplatform.pkgsBuildBuild.qt6.qttranslations
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/kdzf334vrx4765v6d645z680zlivwg5v-qttranslations-6.9.0.drv
% nix-instantiate . -A pkgsCross.aarch64-multiplatform.pkgsBuildHost.qt6.qttranslations
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/kdzf334vrx4765v6d645z680zlivwg5v-qttranslations-6.9.0.drv
```

See https://github.com/NixOS/nixpkgs/pull/246022#issuecomment-1722221646
