From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: missing Xen Hypervisor chapter
Date: Sun, 06 Oct 2024 12:09:19 +0000
Message-ID: <343391.c2395415940@nixpkgs.nixlore.dev>
In-Reply-To: <343391@nixpkgs.nixlore.dev>
References: <343391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343391#issuecomment-2395415940
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also regarding the networkd+ovs setup, setting `Unmanaged` on the member interface won't fix.

```diff
     "xenbr0" = {
       name = "xenbr0";
       address = [ "192.168.0.102/24" ];
       gateway = [ "192.168.0.1" ];
       dns = [ "192.168.0.1" ];
     };
+    "eno1" = {
+      name = "eno1";
+      DHCP = "no";
+      linkConfig = {
+        Unmanaged = "yes";
+      };
+    };
   };
 };
 
 systemd.network.wait-online.ignoredInterfaces = [ "eno1" ];
```

Maybe I missed something, and I will update or reply once I figured it out.
