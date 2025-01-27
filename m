From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Mon, 27 Jan 2025 19:40:52 +0000
Message-ID: <376100.c2616734991@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#issuecomment-2616734991
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your PR!

Package looks good, and nixpkgs-review is happy for me. However, a couple of things for making a complete migration to 4.2:

- You need to add the `netbox_4_2` test, so that this line refers to a test that exists: `netbox = nixosTests.netbox_4_2;`
- We need to set `netbox_4_2` as the new default version for new NixOS installations
- We need to change the `netbox` alias to point to the new latest version 4.2
- We need to remove the old `netbox_4_0` version
- We need to document the breaking change upgrade in the release notes, so that users know that there is a breaking change, know where to find the NetBox release notes, and know how to upgrade their instance.

Would you be okay with doing that?

If you want detailed instructions, you can look at my last major upgrade PR of NetBox, the 2 commits after "netbox_4_1: init at 4.1.3": https://github.com/NixOS/nixpkgs/pull/331750/commits

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376100`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netbox_4_2
