From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sat, 05 Dec 2026 23:55:02 +0000
Message-ID: <595331.c7447936837@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7447936837
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205235502.yJGEeNKclkj_Xwa69erJhIBuMQu1OppH6NdGmE0ki0s@z>

> > Two more rust dependencies in 7.5.1, tmath an tmarkdown, need to be built as separate dyn libs, this is kinda getting ridiculous....
> 
> AI has amplified them so they can now rewrite everything the way they like... I have a feel there will be new rust deps each release from now on rewriting everything that was providing vuln/crash reports and implementing new features.

Like, a more packaging friendly way would be to make this part:

``` 
      cargo init --lib --vcs none --name tdesktop_rust
      printf 'pub use ::tlottie;\npub use ::wallet_engine;\npub use ::tinyasr;\npub use ::tinylid;\npub use ::tmath_c;\npub use ::tmarkdown_c;\n' > src/lib.rs
      cargo add --path ../../tlottie/src --features c-api
      cargo add --path ../../wallet-engine/src
      cargo add --path ../../tinyasr/src --features c-api
      cargo add --path ../../tinylid/src --features c-api
      cargo add --path ../../tmath/src/ffi
      cargo add --path ../../tmarkdown/src/ffi
```

A proper rust crate with a lockfile, so we don't have to package all of them one by one.
