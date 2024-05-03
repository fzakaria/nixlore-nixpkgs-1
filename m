From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Fri, 03 May 2024 14:28:44 +0000
Message-ID: <303790.c2093136699@nixpkgs.nixlore.dev>
In-Reply-To: <303790@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#issuecomment-2093136699
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, drag'n'drop from guest to host fails with:

```
Drag and drop operation from guest to host failed.

DnD: Error: Requesting pending data from guest failed (VERR_TIMEOUT).
Result Code: | VBOX_E_DND_ERROR (0X80BB0011)
-- | --
Component: | GuestDnDSourceWrap
Interface: | IGuestDnDSource {dedfb5d9-4c1b-edf7-fdf3-c1be6827dc28}
Callee: | IDnDSource {d23a9ca3-42da-c94b-8aec-21968e08355d}
```

From host to guest fails with:

```
Drag and drop operation from host to guest failed.

DnD: Error: Moving to 189,208 (screen 0) failed (VERR_TIMEOUT).
Result Code: | VBOX_E_DND_ERROR (0X80BB0011)
-- | --
Component: | GuestDnDTargetWrap
Interface: | IGuestDnDTarget {50ce4b51-0ff7-46b7-a138-3c6e5ac946b4}
Callee: | IDnDTarget {ff5befc3-4ba3-7903-2aa4-43988ba11554}
```

The log of the drag'n'drop service in the guest says this:

![image](https://github.com/NixOS/nixpkgs/assets/37907/2057d281-7b6e-4291-a2a9-285da76b75c9)

So I would say this is an upstream issue?
