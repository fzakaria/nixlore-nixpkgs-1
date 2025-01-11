From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add SSH key password into gnome-keyring
Date: Sat, 11 Jan 2025 01:12:20 +0000
Message-ID: <372802.c2584976783@nixpkgs.nixlore.dev>
In-Reply-To: <372802@nixpkgs.nixlore.dev>
References: <372802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372802#issuecomment-2584976783
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, probably this is my fault, just `ssh` to something triggers correct dialog as well. It's just `ssh-add`  what triggers the incorrect dialog.

I guess it works as intended, `ssh-add` just cannot ask the agent to unlock the key.

The "correct" method to trigger the right dialog would be: 

```
echo 1 | ssh-keygen -Y sign -f ~/.ssh/id_ed25519 -n dummy -
```
