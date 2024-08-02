From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sysusers only for sysusers
Date: Fri, 02 Aug 2024 00:24:23 +0000
Message-ID: <328926.c2264266648@nixpkgs.nixlore.dev>
In-Reply-To: <328926@nixpkgs.nixlore.dev>
References: <328926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328926#issuecomment-2264266648
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

I am afraid this patch has some problems within.

```
       assertion = !opts.isNormalUser;
        message = "systemd-sysusers doesn't create normal users. You can currently only use it to create system users.";
```

First of all, the above assertion is pretty cruel to devs, I had no idea which user is blocking my build so adding "${_username}" as a prefix mite be kind to all of us.

Another problem is I build a kexec image with nixos-images by the modules noninteractive and kexec-installer. The former uses perlless and the latter insert users.user.nixos. I do not know any means to remove the nixos user from the installer hence the following uglyness.

```
 users.users.nixos = {                                                                                                                                                                                                                      
    isSystemUser = true;                                                                                                                                                                                                                     
    isNormalUser = lib.mkForce false;                                                                                                                                                                                                        
  };                                                                                                                                                                                                                                         
  users.users.nixos.group = "nixos";                                                                                                                                                                                                         
  users.groups.nixos = {};                                                                                                                                                                                                                                                  
```

I think there must be an agreement btw the installer in nixos and the perlless otherwise the above error message mite bite us on the long run.

best,
evrim.
