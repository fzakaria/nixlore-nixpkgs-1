From: "dephiros" <dephiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Thu, 26 Sep 2024 11:15:08 +0000
Message-ID: <344604.c2376653731@nixpkgs.nixlore.dev>
In-Reply-To: <344604@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#issuecomment-2376653731
X-GitHub-Login: dephiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently not working. I am running into this error when trying to build `nix-build -A gsts`:
```
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/@xmldom%2fxmldom failed: cache mode is 'only-if-cached' but no cached response 
is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/9kpk62aa3rfy7r96aa07352z2cys5b0l-gsts
-5.0.3-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for th
e actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

error: builder for '/nix/store/vdjv0xc4rmrkz9jkdvxbvrr1h4cljqn5-gsts-5.0.3.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6hjlscbr8kxf1n4blb3snjq0k0npy333-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /private/tmp/nix-build-gsts-5.0.3.drv-0/source/package-lock.json and /nix/store/9kpk62a
a3rfy7r96aa07352z2cys5b0l-gsts-5.0.3-npm-deps/package-lock.json
       > \|Installing dependencies
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/@xmldom%2fxmldom failed: cache mode is 'only-if-cached' but no cached 
response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/9kpk62aa3rfy7r96aa07352z2cys
5b0l-gsts-5.0.3-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above th
at for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run 'nix log /nix/store/vdjv0xc4rmrkz9jkdvxbvrr1h4cljqn5-gsts-5.0.3.drv'.
```
