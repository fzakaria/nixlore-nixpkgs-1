From: "Jacob-P-Busby" <Jacob-P-Busby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Tue, 14 Jan 2025 15:18:24 +0000
Message-ID: <372605.c2590215776@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2590215776
X-GitHub-Login: Jacob-P-Busby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having similar issues trying to create a package for frappe books, an electron accounting app. It appears the intended build behaviour is to fetch some header files from the internet, but it can't due to the nix build environment.

This is the error message I'm given:
```
  • rebuilding native dependency  name=better-sqlite3 version=9.3.0
  ⨯ cannot execute  cause=exit status 1
                    out=$ prebuild-install || node-gyp rebuild --release
    
    info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
    
                    errorOut=warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
    prebuild-install warn install getaddrinfo EAI_AGAIN github.com
    gyp info it worked if it ends with ok
    gyp info using node-gyp@10.2.0
    gyp info using node@22.11.0 | linux | x64
    gyp info find Python using Python version 3.12.8 found at "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3"
    gyp http GET https://electronjs.org/headers/v22.3.27/node-v22.3.27-headers.tar.gz
    gyp http fetch GET https://electronjs.org/headers/v22.3.27/node-v22.3.27-headers.tar.gz attempt 1 failed with EAI_AGAIN
    gyp WARN install got an error, rolling back install
    gyp ERR! configure error 
    gyp ERR! stack FetchError: request to https://electronjs.org/headers/v22.3.27/node-v22.3.27-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN electronjs.org
    gyp ERR! stack at ClientRequest.<anonymous> (/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/node_modules/minipass-fetch/lib/index.js:130:14)
    gyp ERR! stack at ClientRequest.emit (node:events:518:28)
    gyp ERR! stack at emitErrorEvent (node:_http_client:103:11)
    gyp ERR! stack at _destroy (node:_http_client:886:9)
    gyp ERR! stack at onSocketNT (node:_http_client:906:5)
    gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:91:21)
    gyp ERR! System Linux 6.12.8
    gyp ERR! command "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/bin/node" "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
    gyp ERR! cwd /build/source/node_modules/better-sqlite3
    gyp ERR! node -v v22.11.0
    gyp ERR! node-gyp -v v10.2.0
    gyp ERR! not ok 

```
I found a GitHub issue on the node-gyp repo [here](https://github.com/nodejs/node-gyp/issues/1154) but I'm unsure how that would be implemented in a nix-build environment where the header file and hash may change.

Additionally, the header version seems to differ from the actual nodejs version used, so I'm really confused on where to go from here
