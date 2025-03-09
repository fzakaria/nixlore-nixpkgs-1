From: "jrahmatzadeh" <jrahmatzadeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just Perfection Gnome Extension - locks up system on login
Date: Sun, 09 Mar 2025 17:48:55 +0000
Message-ID: <333079.c2708985100@nixpkgs.nixlore.dev>
In-Reply-To: <333079@nixpkgs.nixlore.dev>
References: <333079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333079#issuecomment-2708985100
X-GitHub-Login: jrahmatzadeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Henry-Hiles 
Is there a specific reason why dark mode is missing in NixOS, as mentioned [here](https://gitlab.gnome.org/jrahmatzadeh/just-perfection/-/issues/258#note_2362718)?
The freeze is due to the `_darkMode` property being created asynchronously and [accessed with idle_add()](https://gitlab.gnome.org/jrahmatzadeh/just-perfection/-/blob/b1075042d1c584ba59be516adbb12eabe21e0e21/src/lib/API.js#L3466-3474). I could implement a loop exit after a certain count if the property isn't found, but I believe other extensions use a similar approach for retrieving quick settings properties.
