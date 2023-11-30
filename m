From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pw-viz
Date: Thu, 30 Nov 2023 15:38:16 +0000
Message-ID: <268450.c1834018457@nixpkgs.nixlore.dev>
In-Reply-To: <268450@nixpkgs.nixlore.dev>
References: <268450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268450#issuecomment-1834018457
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be somewhat related to [clang - Rust bindgen causes a "is not a valid Ident" error on build - Stack Overflow](https://stackoverflow.com/questions/76443280/rust-bindgen-causes-a-is-not-a-valid-ident-error-on-build) that points to this bug [thread 'main' panicked at '"__mbstate_t_(anonymous_struct_at_foo_cc_2_3)" is not a valid Ident' · Issue #2312 · rust-lang/rust-bindgen · GitHub](https://github.com/rust-lang/rust-bindgen/issues/2312) which is apparently due to this commit https://github.com/llvm/llvm-project/commit/19e984ef8f49bc3ccced15621989fa9703b2cd5b#diff-cde6fae42b53073a85e0901697f60ea80262705f86643b7b27524c7bd24c6f80.

The SO answer mentions:

>    Specifically, that commit was for Clang 16. Therefore, either downgrade Clang to a version before 16, or update your bindgen crate to v0.62.0 or above (which is when the fix was applied).

so it seems that somehow we need to update some rust stuff. Since it seems like this affect multiple packages, this may need to be done globally? Maybe the maintainers of rustc @cstrahan @globin @Havvy … know more?
