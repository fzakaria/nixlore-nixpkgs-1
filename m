From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_16: init at 16.0.4
Date: Thu, 11 Jul 2024 10:15:41 +0000
Message-ID: <324627.c2222555211@nixpkgs.nixlore.dev>
In-Reply-To: <324627@nixpkgs.nixlore.dev>
References: <324627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324627#issuecomment-2222555211
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, they've changed a license for an opensource version from AGPL to a hand-crafted "opensource" license - https://github.com/gravitational/teleport/releases/tag/v16.0.0

I'll try to clarify this. IANAL, I work at Teleport, but as an engineer and thus am not involved in licensing decisions.

*Teleport Community Edition* refers to the official binaries built by the company from the OSS source code and distributed on goteleport.com. For these, a new unfree license applies as you've noted:

> Companies may use Teleport Community Edition on the condition they have less than 100 employees and less than $10MM in annual revenue (AR). [1]

However, the source code itself hosted at the `gravitational/teleport` repo remains AGPLv3. And as long as you're compiling the source code yourself, you retain all rights of AGPLv3.

> Note: When compiling or cloning the Teleport code yourself, you obtain the Teleport software under AGPLv3 license and are subject to its license terms and restrictions. [1]

In such case, the Teleport Web UI will indicate that this is an "AGPL edition", not a "Community edition"

https://github.com/gravitational/teleport/blob/157d0d788692a11371cf7cf6906fa4730b993838/web/packages/teleport/src/Navigation/Navigation.tsx#L128-L158

Since we compile from source for this nixpkg, I think keeping it marked AGPLv3 is correct.

[1]: <https://goteleport.com/blog/teleport-community-license/>
