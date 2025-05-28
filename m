From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lact: fix opencl support
Date: Wed, 28 May 2025 21:13:20 +0000
Message-ID: <411886.c2917627515@nixpkgs.nixlore.dev>
In-Reply-To: <411886@nixpkgs.nixlore.dev>
References: <411886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411886#issuecomment-2917627515
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411886`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15310286679

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- lact

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- lact

---

Error logs: `aarch64-linux`

lact
<pre>   Compiling easy_fuser v0.4.0
error[E0308]: mismatched types
   --> /build/lact-0.7.4-vendor/easy_fuser-0.4.0/src/unix_fs.rs:844:56
    |
844 |         unsafe { unix_impl::listxattr(c_path.as_ptr(), buf.as_mut_ptr() as *mut i8, buf.len()) };
    |                  --------------------                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `*mut u8`, found `*mut i8`
    |                  |
    |                  arguments to this function are incorrect
    |
    = note: expected raw pointer `*mut u8`
               found raw pointer `*mut i8`
note: function defined here
   --> /build/lact-0.7.4-vendor/easy_fuser-0.4.0/src/unix_fs/linux_fs.rs:58:22
    |
58  | pub(super) unsafe fn listxattr(path: *const c_char, list: *mut c_char, size: size_t) -> ssize_t {
    |                      ^^^^^^^^^                      -----------------

For more information about this error, try `rustc --explain E0308`.
error: could not compile `easy_fuser` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
