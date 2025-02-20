From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Thu, 20 Feb 2025 23:43:40 +0000
Message-ID: <383442.rc1964506118@nixpkgs.nixlore.dev>
In-Reply-To: <383442.rc1962134593@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev> <383442.rc1962134593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442#discussion_r1964506118
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1025,6 +1025,7 @@ in {
>    syncthing-no-settings = handleTest ./syncthing-no-settings.nix {};
>    syncthing-init = handleTest ./syncthing-init.nix {};
>    syncthing-many-devices = handleTest ./syncthing-many-devices.nix {};
> +  syncthing-folders = handleTest ./syncthing-folders.nix {};

There are a some subtle differences, but as far as I am aware the comment for [`runTest`](https://github.com/NixOS/nixpkgs/blob/ce48a0912995379e8e45ef6a8c5e7ec9fc941d16/nixos/tests/all-tests.nix#L59) explains it quite well:

```
  # Using a single instance of nixpkgs makes test evaluation faster.
  # To make sure we don't accidentally depend on a modified pkgs, we make the
  # related options read-only. We need to test the right configuration.
  #
  # If your service depends on a nixpkgs setting, first try to avoid that, but
  # otherwise, you can remove the readOnlyPkgs import and test your service as
  # usual.
```

It basically enforces certain properties of the `nixpkgs` passed in.

As far as I understand there is only 1 real way of defining tests, since `handleTest` is not in the nixos manual.

Relevant manual entry for [nixosTests](https://nixos.org/manual/nixos/stable/index.html#sec-call-nixos-test-in-nixos). That directly reference `runTest`
