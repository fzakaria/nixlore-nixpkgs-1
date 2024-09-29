From: "Deliganli" <Deliganli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Sun, 29 Sep 2024 18:18:51 +0000
Message-ID: <344604.c2381451188@nixpkgs.nixlore.dev>
In-Reply-To: <344604@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#issuecomment-2381451188
X-GitHub-Login: Deliganli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get another error by adding this below to `buildNpmPackage`;
```nix
npmFlags = [ "--silent" ];
```

```
       last 10 log lines:
       > Validating consistency between /build/source/package-lock.json and /nix/store/c7h4afsifl6vi42pabq50b4wq1s2nbs3-gsts-npm-deps/package-lock.json
Installing dependencies
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

and I think better error with below added;

```nix
makeCacheWritable = true;
```

```log
       last 10 log lines:
       > npm error request to https://registry.npmjs.org/@xmldom%2fxmldom failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error A complete log of this run can be found in: /build/cache/_logs/2024-09-29T18_15_14_697Z-debug-0.log
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

However couldn't progress further
