From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 27 Sep 2024 04:02:19 +0000
Message-ID: <343184.c2378356658@nixpkgs.nixlore.dev>
In-Reply-To: <343184@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#issuecomment-2378356658
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails downloading the dependencies when running in a sandbox on Darwin:

```sh
error: builder for '/nix/store/hh67saalia7zjwcdd1znvgfzfvkmqnkv-hf-hub-6303587.drv' failed with exit code 1;
       last 6 log lines:
       > exporting https://github.com/huggingface/hf-hub (rev 6303587576f8a1ce9f91f8274265a153b89afb6e) into /nix/store/h8cpn2clz3znfysp353n4b19s8mcrflm-hf-hub-6303587
       > Initialized empty Git repository in /nix/store/h8cpn2clz3znfysp353n4b19s8mcrflm-hf-hub-6303587/.git/
       > fatal: unable to access 'https://github.com/huggingface/hf-hub/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/huggingface/hf-hub/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/huggingface/hf-hub/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > Unable to checkout 6303587576f8a1ce9f91f8274265a153b89afb6e from https://github.com/huggingface/hf-hub.
       For full logs, run 'nix log /nix/store/hh67saalia7zjwcdd1znvgfzfvkmqnkv-hf-hub-6303587.drv'.
error: 1 dependencies of derivation '/nix/store/5491jjd7b64yan5jw5lfziv4nfhxp97w-hf-hub-0.3.2.drv' failed to build
error: builder for '/nix/store/mf2i7rmfanafkwpgqhyp9jshq5ybh48c-tree-sitter-zig-7c5a29b.drv' failed with exit code 1;
       last 6 log lines:
       > exporting https://github.com/maxxnino/tree-sitter-zig (rev 7c5a29b721d409be8842017351bf007d7e384401) into /nix/store/5b5ba6dhbhyqd0y3i24x5lspcnrlnq6k-tree-sitter-zig-7c5a29b
       > Initialized empty Git repository in /nix/store/5b5ba6dhbhyqd0y3i24x5lspcnrlnq6k-tree-sitter-zig-7c5a29b/.git/
       > fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/maxxnino/tree-sitter-zig/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > Unable to checkout 7c5a29b721d409be8842017351bf007d7e384401 from https://github.com/maxxnino/tree-sitter-zig.
       For full logs, run 'nix log /nix/store/mf2i7rmfanafkwpgqhyp9jshq5ybh48c-tree-sitter-zig-7c5a29b.drv'.
error: 1 dependencies of derivation '/nix/store/gk9q51gmcbrsmjixc8lqxcz9039z41pi-tree-sitter-zig-0.0.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/92vk52df40l5cgl4j2621j9scql3l6sj-cargo-vendor-dir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8j14w4ww570rz1m4ff1s2s2jwbkp7c9-lsp-ai-0.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nvk0zwcq15kgcjrxprlcq9r4rnwl5dks-review-shell.drv' failed to build
```

Try adding darwin's CoreServices to your build inputs. (I added a suggested change)
