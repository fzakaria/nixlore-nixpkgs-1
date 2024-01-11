From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: Can only ever run as user called "sabnzbd"
Date: Thu, 11 Jan 2024 10:18:16 +0000
Message-ID: <276994.c1886791270@nixpkgs.nixlore.dev>
In-Reply-To: <276994@nixpkgs.nixlore.dev>
References: <276994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276994#issuecomment-1886791270
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix this by adding `homeMode = "770"` in the config for the sabnzbd user in the module:

```
users.users.sabnzbd = {
    uid = config.ids.uids.sabnzbd;
    group = "sabnzbd";
    description = "sabnzbd user";
    home = "/var/lib/sabnzbd/"; 
    homeMode = "770" # Here's the fix!
    createHome = true;
};
```

`770` would give full directory privileges to the sabnzbd user, along with anyone that you add to the sabnzbd group.
EDIT: Oh my god, I have had to edit this post like 11 times.
