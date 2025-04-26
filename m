From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.27.1 -> 1.28.2
Date: Sat, 26 Apr 2025 05:41:21 +0000
Message-ID: <397177.c2831874940@nixpkgs.nixlore.dev>
In-Reply-To: <397177@nixpkgs.nixlore.dev>
References: <397177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397177#issuecomment-2831874940
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the `0001-dynamically-patchelf-binaries.patch` needs to be updated for 1.28.1 as well. rustup no longer has a globally defined `debug!` macro, I think they switched to the `tracing` crate. I am not sure the best direction to go in the patch, but it currently uses `debug!` which no longer exits in the namespace.
> 
> Maybe something like this?
> 
> ```diff
> diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
>         index dfccc661..85233f3b 100644
>         --- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
>         +++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
>         @@ -8,7 +8,7 @@ diff --git a/src/dist/component/package.rs b/src/dist/component/package.rs
>          
>           use anyhow::{Context, Result, anyhow, bail};
>           use tar::EntryType;
>         -use tracing::warn;
>         +use tracing::{debug, warn};
>          
>           use crate::diskio::{CompletedIo, Executor, FileBuffer, IO_CHUNK_SIZE, Item, Kind, get_executor};
>           use crate::dist::component::components::*;
> ```

Can you commit to this branch yourself? I can't apply that patch.
