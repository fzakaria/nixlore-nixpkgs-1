From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_sby:_Fix_description._Remove_duplicated_inp?= =?utf-8?q?uts._--replace-fail_instea=E2=80=A6?=
Date: Thu, 22 Aug 2024 22:46:01 +0000
Message-ID: <336519.c2305872040@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519#issuecomment-2305872040
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what do you mean by
> 
> > This breaks patches

Each phase should run the pre and post hooks, i.e.
```nix
patchPhase = ''
  runHook prePatch
  ...
  runHook postPatch
'';
```

and the default `patchPhase` iterates over and applies the array `patches` which in this case is unset. The reason it "breaks" is because now overriding the `patches` attribute does nothing
