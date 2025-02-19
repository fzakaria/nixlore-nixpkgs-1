From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Wed, 19 Feb 2025 20:50:32 +0000
Message-ID: <383276.c2669730600@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2669730600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 0ea92b8f27bd..da4895670204 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -664,6 +664,8 @@ in {
           # Alexa looks for the service on port 80
           # https://www.home-assistant.io/integrations/emulated_hue
           "CAP_NET_BIND_SERVICE"
+        ] ++ optionals (useComponent "homeassistant_alerts") [
+          "CAP_NET_RAW"
         ] ++ optionals (useComponent "nmap_tracker") [
           # https://www.home-assistant.io/integrations/nmap_tracker#linux-capabilities
           "CAP_NET_ADMIN"
```
should fix this but I don't think it's a good idea before we know why it would ping.
