From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway-wallet: 5.17.10 -> 5.19.4
Date: Sun, 01 Sep 2024 05:02:25 +0000
Message-ID: <338729.c2323169094@nixpkgs.nixlore.dev>
In-Reply-To: <338729@nixpkgs.nixlore.dev>
References: <338729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338729#issuecomment-2323169094
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried running with:

```console
nix run github:r-ryantm/nixpkgs/auto-update/railway-wallet
```

And it crashed my GPU with:

```
ERROR:context_group.cc(330) ContextResult::kFatalFailure: maximum cube texture size is too small (-2147483648, should be 256).
ERROR:command_buffer_proxy_impl.cc(128) Context Result::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
```

I then tried v5.17.10 from master and noticed that it also crashes my GPU with the same errors when running it. I totally missed this when merging #337481 thinking it was a trivial patch update :sweat: 

@wanderer any chance you're seeing these same bugs? Or maybe @railway-wallet has any similar reports?

My system output:

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
 ```

with GNOME + Wayland + AMD Radeon™ RX 6900 XT.

Edit: Specifically, seems like some graphics-related updated between 5.17.0 and 5.17.10 causing my issue.
