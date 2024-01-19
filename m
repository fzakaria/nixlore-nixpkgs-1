From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Fri, 19 Jan 2024 20:30:49 +0000
Message-ID: <281924.c1901070701@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1901070701
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli

From: https://docs.ceph.com/en/mimic/ceph-volume/lvm/activate/#summary

![image](https://github.com/NixOS/nixpkgs/assets/998763/e3c14523-d997-46d0-9dba-ad75ed79f696)

tldr; `ceph-volume` tries to activate the LVMs themselves if they are not activated already, and... if it was only that, you're right, we wouldn't need it. But, activation step 3 and 4 prepares "stuff" in /var which needs to be present before that start of the OSD's will succeed.

`--no-systemd` just tells ceph-volume to skip step 2, which would fail hard on NixOS anyway.
