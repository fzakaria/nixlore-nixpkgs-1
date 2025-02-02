From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: declarative blueprints
Date: Sun, 02 Feb 2025 20:37:43 +0000
Message-ID: <377688.rc1938574881@nixpkgs.nixlore.dev>
In-Reply-To: <377688.patch.da7138684bdd@nixpkgs.nixlore.dev>
References: <377688@nixpkgs.nixlore.dev> <377688.patch.da7138684bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377688#discussion_r1938574881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix

Should we also test, that the files appear with the correct filename in the correct location?

```patch
diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 131ba069ff03..0b50d1a3f832 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -209,6 +209,10 @@ in
           hass.wait_for_open_port(8123)
           hass.succeed("curl --fail http://localhost:8123/lovelace")
 
+      with subtest("Check that blueprints get installed"):
+          hass.succeed("test -e ${configDir}/blueprints/automation/motion_light.yaml")
+          hass.succeed("test -e ${configDir}/blueprints/template/inverted_binary_sensor.yaml")
+
       with subtest("Check that custom components get installed"):
           hass.succeed("test -f ${configDir}/custom_components/prometheus_sensor/manifest.json")
           for integration in ("prometheus_sensor", "spook", "spook_inverse"):
