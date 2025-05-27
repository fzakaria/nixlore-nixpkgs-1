From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: simplify src attribute inheritance
Date: Tue, 27 May 2025 16:00:11 +0000
Message-ID: <409614.c2913129309@nixpkgs.nixlore.dev>
In-Reply-To: <409614@nixpkgs.nixlore.dev>
References: <409614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409614#issuecomment-2913129309
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative to this PR would be to try and merge `meta` and `passthru` with `src`, and the possibilities and edge cases are endless and would obscure "buisness-logic" part of the function.
Here are a couple of ways to deal with it at the calling site:

```nix
# if someDrv is overrideable:
applyPatches {
  src = someDrv.overrideAttrs (old: {
    meta = (old.meta or {}) // {
      homepage = "foobar";
    };
  });
  postPatch = "true";
}

# if someDrv is not overrideable but still an attrset:
applyPatches {
  src = someDrv // {
    meta = (someDrv.meta or {}) // {
        homepage = "foobar";
    };
  };
  postPatch = "true";
}

# if someDrv is not an attrset, i.e. a path:
(applyPatches {
  src = /foo/bar;
  postPatch = "true";
}).overrideAttrs (old: {
  meta = (old.meta or { }) //{
    homepage = "foobar";
  };
})
```
