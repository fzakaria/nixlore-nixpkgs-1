From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] polaris: 0.14.3 -> 0.15.0
Date: Mon, 10 Feb 2025 06:33:41 +0000
Message-ID: <379645.c2647068052@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645#issuecomment-2647068052
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Does the systemd unit work for you? I had to apply this:

```diff
diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
index 834ceb8c1c6a..1e3a0b289ae7 100644
--- a/nixos/modules/services/misc/polaris.nix
+++ b/nixos/modules/services/misc/polaris.nix
@@ -91,10 +91,11 @@ in
       serviceConfig = rec {
         User = cfg.user;
         Group = cfg.group;
-        DynamicUser = true;
+        #DynamicUser = true;
         SupplementaryGroups = cfg.extraGroups;
         StateDirectory = "polaris";
         CacheDirectory = "polaris";
+        WorkingDirectory = "/var/lib/polaris/";
         ExecStart = escapeShellArgs (
           [
             "${cfg.package}/bin/polaris"
@@ -115,8 +116,8 @@ in

         # Security options:

-        #NoNewPrivileges = true; # implied by DynamicUser
-        #RemoveIPC = true; # implied by DynamicUser
+        NoNewPrivileges = true; # implied by DynamicUser
+        RemoveIPC = true; # implied by DynamicUser

         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
@@ -125,7 +126,7 @@ in

         LockPersonality = true;

-        #PrivateTmp = true; # implied by DynamicUser
+        PrivateTmp = true; # implied by DynamicUser
         PrivateDevices = true;
         PrivateUsers = true;

@@ -143,7 +144,7 @@ in
           "AF_UNIX"
         ];
         RestrictRealtime = true;
-        #RestrictSUIDSGID = true; # implied by DynamicUser
+        RestrictSUIDSGID = true; # implied by DynamicUser

         SystemCallArchitectures = "native";
         SystemCallErrorNumber = "EPERM";
```
and also had to put the creation of the user and group into my own config file. I feel like the user and group should be created automatically, if they weren't set to anything other than the default. 🤔
