From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Mon, 09 Sep 2024 00:36:50 +0000
Message-ID: <330708.c2336895629@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#issuecomment-2336895629
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

1. Bump from `24.04.5-3` to `24.04.6-1`. In this version, the new option `mount_namespaces` is introduced. When enabled, the WSD don't call setcap/suid wrappers, so I've removed the related patches and wrappers from the PR.
2. The module is now configured using RFC42-style freeform.
3. Add an update script.

---

I've considered the following alternative freeform approaches:

1. Generate `coolwsd.xml` from scratch. This option assumes that we abandon the default [`coolwsd.xml.in`] and write an almost empty one instead. AFAIU, it's not possible to load the default XML and an additional one. I've abandoned the idea because defaults in `coolwsd.xml.in` are not exactly the same as built-in default values defined in [`COOLWSD.cpp`] despite the comment saying the opposite.

2. Keep the default `coolwsd.xml` and let the user configure command line options through `extraOptions`. E.g. `extraOptions = [ "--o:ssl.enable=false" "--o:ssl.termination=false" ];`. Drawbacks are described in [RFC-42](https://github.com/NixOS/rfcs/blob/62d1245ec1eae275edb996229585637035c02538/rfcs/0042-config-option.md#part-1-structural-settings-instead-of-stringly-extraconfig).

3. Keep the default `coolwsd.xml` and let the user configure options through freeform, and convert it into command line options. It's get a bit complicated when we have to deal with arrays and XML attributes.

4. Implemented in this PR: Merge the values from freeform config into the default [`coolwsd.xml.in`]. It is done by converting `coolwsd.xml` into JSON, then merging it with freeform values using `jq`, then converting it back to XML.

[`coolwsd.xml.in`]: https://github.com/CollaboraOnline/online/blob/cp-24.04.6-3/coolwsd.xml.in
[`COOLWSD.cpp`]: https://github.com/CollaboraOnline/online/blob/cp-24.04.6-3/wsd/COOLWSD.cpp#L2033-L2205
