From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: does not include openvswitch in path
Date: Wed, 21 Feb 2024 14:36:42 +0000
Message-ID: <290427.c1956791644@nixpkgs.nixlore.dev>
In-Reply-To: <290427@nixpkgs.nixlore.dev>
References: <290427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290427#issuecomment-1956791644
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but if I configure it using nixos, I get other problems (incus is deleting the whole bridge whenever I shut down a container and I don’t know what part of nixos is responsible for it), so I have switched to configuring it with networkmanager, where it all works well, as long as I add openvswitch to path.

But here is a very simple example with a nixos configuration:
  virtualisation.vswitch.enable = true;
  networking.vswitches =
  {
    br0 = {
      interfaces = {
        eth0 = { };
      };
    };
  };
  networking.interfaces.vmbr0.useDHCP = true;

Just adjust eth0 to whatever device you want to add to the bridge.

Then in incus, we can add a profile. Easy way to do this is set up the default profile. Then we copy it to a new one:

incus copy profile default ovstest

and edit it

incus profile edit ovstest

Then replace the networking eth0 part with the below:

devices:
  eth0:
    name: eth0
    nictype: bridged
    parent: br0
    type: nic

Then make a container on the profile:

incus launch images:debian/bookworm mycontainer —profile ovstest

It should work fine, but (this is a bug I think I haven’t reported because it could be my own stupidity) when you stop the container

incus stop mycontainer

All of your configured bridges will be missing, completely.

So the way I do it now is enabling network manager. We can add eth0 to a network manager-defined ovs bridge this way:
https://blog.oddbit.com/post/2020-02-15-configuring-open-vswitch-with/￼

Setting it up like this, and adding the line below, everything is working as expected.

(If I don’t add the path = line, the virtual ethernet devices don’t get cleaned up when incus shuts down a container, which is why I filed the bug report to try to have it included default)

systemd.services.incus = {
    path = [ pkgs.openvswitch ];

Hopefully this answers what you are looking for.

> On Feb 21, 2024, at 23:25, Adam C. Stephens ***@***.***> wrote:
>
>
> Do you have a vswitch configuration you're able to share?
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/290427#issuecomment-1956768582>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAV7MGPP4KB65MIVRLE3GUTYUX7XPAVCNFSM6AAAAABDS7YWESVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSNJWG43DQNJYGI>.
> You are receiving this because you authored the thread.
>
