From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Tue, 25 Jun 2024 00:50:25 +0000
Message-ID: <322022.c2187703249@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2187703249
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it more, I realized what I am saying is a bit off. When I typed this I was thinking for some reason that `resolved` would impact the way NSS worked but of course it doesn't, `resolved` is just another NSS module. The real trouble is what NixOS does when `resolved` is enabled:

```
hosts:     mymachines resolve [!UNAVAIL=return] files myhostname libvirt libvirt_guest dns
```

That `!UNAVAIL=return` is a problem. Per the man page:

```
unavail    
       The service is permanently unavailable.  This can mean
       either that the required file cannot be read, or, for
       network services, that the server is not available or
       does not allow queries.  The default action for this
       condition is "continue".
...
return Return a result now.  Do not call any further lookup
       functions.  However, for compatibility reasons, if
       this is the selected action for the group database and
       the notfound status, and the configuration file does
       not contain the initgroups line, the next lookup
       function is always called, without affecting the
       search result.
```

So, as long as `resolved` can be reached, _none_ of the other NSS modules will be consulted. This makes sense: `systemd-resolved` supports a lot of the functionality normally handled by multiple NSS modules (like mDNS) and so it doesn't really make sense to run the vast majority of NSS modules.

I don't really know what the best thing to do here would be. I'm pretty sure we don't really want the libvirt NSS modules to be higher priority than resolved, and we also don't want the fallback NSS modules to run if resolved is working. I don't think the `nsswitch.conf` file has advanced enough syntax to support this.

Really, I think the best bet would be to add an assertion to the libvirt NSS module that ensures it is not enabled with resolved, at least for now. Assuming there's no more obvious better solution here, the better way to go is probably to just avoid the NSS modules altogether and integrate with `systemd-resolved` more directly somehow.

Sorry for the confusion, I always get tangled up in the details with these things.
