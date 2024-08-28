From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.46.1 -> 1.47.0
Date: Wed, 28 Aug 2024 17:26:38 +0000
Message-ID: <336919.c2315899362@nixpkgs.nixlore.dev>
In-Reply-To: <336919@nixpkgs.nixlore.dev>
References: <336919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336919#issuecomment-2315899362
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I could deduce is that the go closure has the required modules. I think the issue is that it's not using it as intended.

```console
> nix-build -A netdata.netdata-go-modules 
Finished at 19:24:03 after 0s
/nix/store/xiapjp91jwhv5kr776pqwsnn0fhpqsw7-netdata-go-plugins-1.47.0-go-modules

> find /nix/store/xiapjp91jwhv5kr776pqwsnn0fhpqsw7-netdata-go-plugins-1.47.0-go-modules -name 'go-flags'
/nix/store/xiapjp91jwhv5kr776pqwsnn0fhpqsw7-netdata-go-plugins-1.47.0-go-modules/github.com/jessevdk/go-flags
```

---

**EDIT**

Found the culprit https://github.com/netdata/netdata/blob/6a75ccdfd73b6fbf3bb6e2f92887f1e23ede3fd6/packaging/cmake/Modules/NetdataGoTools.cmake#L36C75-L36C107. GOPROXY variable gets manually set.

```
COMMAND "${CMAKE_COMMAND}" -E env GOROOT=${GO_ROOT} CGO_ENABLED=0 GOPROXY=https://proxy.golang.org,direct "${GO_EXECUTABLE}" build -buildvcs=false -ldflags "${GO_LDFLAGS}" -o "${CMAKE_BINARY_DIR}/${output}" "./${build_dir}"
```
