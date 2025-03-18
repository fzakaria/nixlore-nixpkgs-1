From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package cuSPARSELt
Date: Tue, 18 Mar 2025 07:01:22 +0000
Message-ID: <270446.c2731890144@nixpkgs.nixlore.dev>
In-Reply-To: <270446@nixpkgs.nixlore.dev>
References: <270446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270446#issuecomment-2731890144
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying to build `cusparselt` for `cuda-library-samples` but haven't succeeded.
> 
> How do you build cuda-library-samples for cusparselt? I am having hard time to figure this one out.

I have succeeded in building cuda-library-samples for cusparselt. There are some quirks that seem unnecessary. For example, I have organised the code for cusparselt using the code from cutensor and it doesn't populate the `lib64` folder but only populate `lib`. However, cuda-library-samples requires `lib64`, so I postPatched it like below.
```nix
+      postPatch = ''
+        substituteInPlace CMakeLists.txt \
+          --replace-fail "''${CUSPARSELT_ROOT}/lib64/libcusparseLt.so" "${lib.getLib cusparselt}/lib/libcusparseLt.so" \
+          --replace-fail "''${CUSPARSELT_ROOT}/lib64/libcusparseLt_static.a" "${lib.getStatic cusparselt}/lib/libcusparseLt_static.a"
+      '';
```
