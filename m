From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Mon, 29 Jul 2024 18:55:13 +0000
Message-ID: <322593.c2256676930@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#issuecomment-2256676930
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Vinetos 

Could you please add `python-neutronclient` and `python-octaviaclient` to `passthru.optional-dependencies.cli-plugins` in the pkgs/development/python-modules/python-openstackclient/default.nix file, please? :)

If you add your 2 new OpenStack CLI plugin packages inside this list, it will build the `openstackclient-full` package with your new packages which is the OpenStack Client with all the CLI plugins enabled.

```diff
diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index e3dd953e93b0..90ebcbe8ed6a 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -13,7 +13,9 @@
   python-ironicclient,
   python-keystoneclient,
   python-manilaclient,
+  python-neutronclient,
   python-novaclient,
+  python-octaviaclient,
   python-openstackclient,
   requests-mock,
   setuptools,
@@ -73,6 +75,8 @@ buildPythonPackage rec {
         python-heatclient
         python-ironicclient
         python-manilaclient
+        python-neutronclient
+        python-octaviaclient
       ];
     };
     tests.version = testers.testVersion {
```

Thank you for your PR :)
