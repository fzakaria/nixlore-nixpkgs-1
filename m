From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] thunderbird-bin: add 137.0.2 as thunderbird-latest-bin
Date: Thu, 01 May 2025 04:21:14 +0000
Message-ID: <403212.patch.c098cfd673ec@nixpkgs.nixlore.dev>
In-Reply-To: <403212@nixpkgs.nixlore.dev>
References: <403212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403212/commits/c098cfd673ecf5578a4aed49d9e905fd5bbffbe8
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/update.nix           |   2 +-
 .../mailreaders/thunderbird-bin/default.nix   |   7 +-
 .../thunderbird-bin/release_esr_sources.nix   | 797 ++++++++++++++++++
 .../thunderbird-bin/release_sources.nix       | 530 ++++++------
 pkgs/top-level/all-packages.nix               |  18 +-
 5 files changed, 1082 insertions(+), 272 deletions(-)
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix

diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
index 471719e98278..b1fd1a32f6e2 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/update.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/update.nix
@@ -93,7 +93,7 @@ writeScript "update-${pname}" ''
   }
   EOF
 
-  mv $tmpfile ${channel}_sources.nix
+  mv $tmpfile ${channel}${if versionSuffix == "" then "" else "_${versionSuffix}"}_sources.nix
 
   popd
 ''
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index e7c901d5cbd6..58f06a6b469c 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -3,6 +3,7 @@
 # To update `thunderbird-bin`'s `release_sources.nix`, run from the nixpkgs root:
 #
 #     nix-shell maintainers/scripts/update.nix --argstr package pkgs.thunderbird-bin-unwrapped
+#     nix-shell maintainers/scripts/update.nix --argstr package pkgs.thunderbird-esr-bin-unwrapped
 {
   lib,
   stdenv,
@@ -24,6 +25,7 @@
   systemLocale ? config.i18n.defaultLocale or "en_US",
   patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
   generated,
+  versionSuffix ? "",
 }:
 
 let
@@ -62,8 +64,7 @@ stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://download-installer.cdn.mozilla.net/pub/thunderbird/releases/${version}/${source.arch}/${source.locale}/thunderbird-${version}.tar.bz2";
-    inherit (source) sha256;
+    inherit (source) url sha256;
   };
 
   nativeBuildInputs = [
@@ -111,12 +112,12 @@ stdenv.mkDerivation {
       curl
       gnupg
       runtimeShell
+      versionSuffix
       ;
     baseName = "thunderbird";
     channel = "release";
     basePath = "pkgs/applications/networking/mailreaders/thunderbird-bin";
     baseUrl = "http://archive.mozilla.org/pub/thunderbird/releases/";
-    versionSuffix = "esr";
   };
 
   passthru = {
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
new file mode 100644
index 000000000000..4e91a406cc57
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -0,0 +1,797 @@
+{
+  version = "128.9.2esr";
+  sources = [
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/af/thunderbird-128.9.2esr.tar.bz2";
+      locale = "af";
+      arch = "linux-x86_64";
+      sha256 = "aedc246acba5af959ba0413882aa149a458841ac254d62a1f5dafd3bdd9cc472";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ar/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ar";
+      arch = "linux-x86_64";
+      sha256 = "11fc9a81c124d723fe5cf13b7afd97915fff67ad88a0df3795524fc1895aea9a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ast/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ast";
+      arch = "linux-x86_64";
+      sha256 = "cb8483973123002ae993ecfdccc2c548c8a88eea7a13556bf7b9cc6522710f5b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/be/thunderbird-128.9.2esr.tar.bz2";
+      locale = "be";
+      arch = "linux-x86_64";
+      sha256 = "daf4fe4ff79cf2dd5bb6974d4b96b1023e48fcf858a47a6a2f80c9f94a241bf5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/bg/thunderbird-128.9.2esr.tar.bz2";
+      locale = "bg";
+      arch = "linux-x86_64";
+      sha256 = "1f75adfd5a34d349b7ff3498b74846d7f183dfeffe71c95898edbb1cdd347af5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/br/thunderbird-128.9.2esr.tar.bz2";
+      locale = "br";
+      arch = "linux-x86_64";
+      sha256 = "0099c80187ed38588577025c18a16f4a1f97d34358c1c141253acb8284c0d7b9";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ca/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ca";
+      arch = "linux-x86_64";
+      sha256 = "3dd450c1394d0511086fe359397f10ba2286f351a439debdf7243d372dd4e82a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cak/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cak";
+      arch = "linux-x86_64";
+      sha256 = "8be34e4111812242e66e26ce132aa5cfd4207f54c5f6b526177faba1040f7e5b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cs/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cs";
+      arch = "linux-x86_64";
+      sha256 = "56287abaebf7a18f6bb4ccf6b211c3a484fc906ae0a95ff8a57bdb0c0dc610e7";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cy/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cy";
+      arch = "linux-x86_64";
+      sha256 = "b10d11edb5eea9d379ee46e91446d9ad0f4e13c51301fc3c86b1b3b29ce68544";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/da/thunderbird-128.9.2esr.tar.bz2";
+      locale = "da";
+      arch = "linux-x86_64";
+      sha256 = "4c2938e2e5d6f3a87332e2facb917e713dac353d1ea59a28ca8061595fc1ab10";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/de/thunderbird-128.9.2esr.tar.bz2";
+      locale = "de";
+      arch = "linux-x86_64";
+      sha256 = "d4936702e75b71a18d36bc4f4c62a4f5bce75e4704ee9f968f4971466798b372";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/dsb/thunderbird-128.9.2esr.tar.bz2";
+      locale = "dsb";
+      arch = "linux-x86_64";
+      sha256 = "2aa5d5aa83026a49c4eb24f8ae7d918c1c82f1a5e0f3066b7041296479131c13";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/el/thunderbird-128.9.2esr.tar.bz2";
+      locale = "el";
+      arch = "linux-x86_64";
+      sha256 = "27057c8273f6783a7176959ae2fd19f8e2e2416cc29d64c7b64f30e83f091598";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-CA/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-CA";
+      arch = "linux-x86_64";
+      sha256 = "103162be5b27f412b24174e98bb75e8d467ad49dfcdebefa0c75371da44be009";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-GB/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-GB";
+      arch = "linux-x86_64";
+      sha256 = "1b2c8555c69f52be42c6857944b02a04b6a91b9e2438dfd376b8215ae5e7ccf6";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-US/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-US";
+      arch = "linux-x86_64";
+      sha256 = "b32a370c7ccf9344493856a508845dd29c904ecbca9c1faa9c788a42a3d2d89f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-AR/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-AR";
+      arch = "linux-x86_64";
+      sha256 = "d8b3f556e025d488d21d5483b7aa3b5648ddb3fca8fd3260f42e01d272febf35";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-ES/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-ES";
+      arch = "linux-x86_64";
+      sha256 = "52060be7f02ea93ca75dd3514a791a7231e45ef688bd748f6e06b159ae346cec";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-MX/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-MX";
+      arch = "linux-x86_64";
+      sha256 = "61e02c8ebbf26f6dbc1714d84a3fb87281a6c0c88ede9a81fc374b873ab886b5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/et/thunderbird-128.9.2esr.tar.bz2";
+      locale = "et";
+      arch = "linux-x86_64";
+      sha256 = "c7b35b9b024c830897429ab8a7c3d0d55d8007ac1afd7bdd5981546772101325";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/eu/thunderbird-128.9.2esr.tar.bz2";
+      locale = "eu";
+      arch = "linux-x86_64";
+      sha256 = "def113bfe9f855a2a4d898c493f84e95e5919ee9ebe46021fd35b8721f2547c8";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fi/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fi";
+      arch = "linux-x86_64";
+      sha256 = "7f60dfd652fffc015232ea0b03b4259d38cb553cc0bef83030d8e1695be6938d";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fr";
+      arch = "linux-x86_64";
+      sha256 = "e6367e4afb84e73152fc8407001d1442d73356501f208f299d84f41b1ed01e17";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fy-NL/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fy-NL";
+      arch = "linux-x86_64";
+      sha256 = "9917344f3a065cad38b00f693971f6d9e86823046d55c7060c9b049086dcf998";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ga-IE/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ga-IE";
+      arch = "linux-x86_64";
+      sha256 = "3afc13fdd4e4810e81e26bc54c5a44fe83c2235b65b2833fe1b6706bd2f4b139";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/gd/thunderbird-128.9.2esr.tar.bz2";
+      locale = "gd";
+      arch = "linux-x86_64";
+      sha256 = "29d58e819ffc98c494d900b0a799d80f809274d7bb8ed36f36015c6aa4911521";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/gl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "gl";
+      arch = "linux-x86_64";
+      sha256 = "0af1c4a750c6f5eafe11f455de8e037228d89fc638de4f69cbc685fb42f9ba1a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/he/thunderbird-128.9.2esr.tar.bz2";
+      locale = "he";
+      arch = "linux-x86_64";
+      sha256 = "fd3c05162bff13f8c0ab73d0be85c08ee75a93f7b2e57361bd224955eb40ec8f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hr";
+      arch = "linux-x86_64";
+      sha256 = "bbc60804dd01dc1b8b8ef7bcf6410401e0e3406e8248783573abc616099ef180";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hsb/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hsb";
+      arch = "linux-x86_64";
+      sha256 = "720a44c20fd9c6bf80d8dcba1f1d3704d222c9dd9ef394e2dff4ed2fe49ba779";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hu/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hu";
+      arch = "linux-x86_64";
+      sha256 = "03391b360918b4fa6a405a5522d82cfb3e68102b6a7ca2bcfbaaf84f1df175ab";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hy-AM/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hy-AM";
+      arch = "linux-x86_64";
+      sha256 = "8d88f133d3499eefb1b4b01ee0ecd7c7a7e0dfd261d0662dc8fb449d66b2ceb8";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/id/thunderbird-128.9.2esr.tar.bz2";
+      locale = "id";
+      arch = "linux-x86_64";
+      sha256 = "03ba72e400152d8464cfdf8c115833229171fc517cdf7493b5b753744105f5de";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/is/thunderbird-128.9.2esr.tar.bz2";
+      locale = "is";
+      arch = "linux-x86_64";
+      sha256 = "13441515e3dfe06d9748abaebf0b982813550761f824f277dd70d991c06a9cca";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/it/thunderbird-128.9.2esr.tar.bz2";
+      locale = "it";
+      arch = "linux-x86_64";
+      sha256 = "e942ead46e2ca5c82faf0a9c3d98ba1a54f22e21571b938bf0780501e76b2e88";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ja/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ja";
+      arch = "linux-x86_64";
+      sha256 = "5423ab42fdeba564049cb97bfc4dc638cc8c07e34866ec19e16aeede83aaa937";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ka/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ka";
+      arch = "linux-x86_64";
+      sha256 = "e1af08dadc08607a513fddd85a73cfeb31a9b7cdc697936fa623fb2d2191c50c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/kab/thunderbird-128.9.2esr.tar.bz2";
+      locale = "kab";
+      arch = "linux-x86_64";
+      sha256 = "b5da89621f22b454c6ce949811ea408f0a960d17a61db3ead0972277766ecfdf";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/kk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "kk";
+      arch = "linux-x86_64";
+      sha256 = "62b9e71bfbc61f55a01d993b415eb8f3600180033714001b91642db194ad4c76";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ko/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ko";
+      arch = "linux-x86_64";
+      sha256 = "e6b0bdd3f9c24a1fd703d33acf9087133f7e39281e8ff1ddc9ca402058fe2b5d";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/lt/thunderbird-128.9.2esr.tar.bz2";
+      locale = "lt";
+      arch = "linux-x86_64";
+      sha256 = "93981c55695e5a1b957b2c26d9a8672b114aa39deb4aed150b90538b0bdde906";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/lv/thunderbird-128.9.2esr.tar.bz2";
+      locale = "lv";
+      arch = "linux-x86_64";
+      sha256 = "7062d9bc31ad8e09b9676df1ff3e6e21e56b2531c4e3b02d06451c0ac69b7006";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ms/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ms";
+      arch = "linux-x86_64";
+      sha256 = "95aec53cbe42d9c8690ad8c6d9bb73f9cad3f6d4aa9e8ed505b84c2206f03312";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nb-NO/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nb-NO";
+      arch = "linux-x86_64";
+      sha256 = "a016a592f41ebcb4c8fdc9d8cb589f5dd0027aef26799a2be600bb79b296c185";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nl";
+      arch = "linux-x86_64";
+      sha256 = "d8c009cc0add26bd182b26275756cbf5e3d7ce6d10294b573efe850dddaf3112";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nn-NO/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nn-NO";
+      arch = "linux-x86_64";
+      sha256 = "b6e578de4e107e989f2339171e8e4076aad9d1e4257691cb5cd29b0971a0f696";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pa-IN/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pa-IN";
+      arch = "linux-x86_64";
+      sha256 = "dbdbf3726d9f319348542d6e6a81fc48446b3f25bc856a0efa72b5330350f539";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pl";
+      arch = "linux-x86_64";
+      sha256 = "955113ab1b3c70f1753a00fb16409c3259c30cd406882a5c6432f352e3017758";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pt-BR/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pt-BR";
+      arch = "linux-x86_64";
+      sha256 = "36013c7d86f3d6e3a06defe59fc89956ecadbf818f3b4fdf8d9c96db8b9030ca";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pt-PT/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pt-PT";
+      arch = "linux-x86_64";
+      sha256 = "7665f711c3f2ce910ec0fec70e88fc80fd11671825381a1f0bdbbba3d21fe641";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/rm/thunderbird-128.9.2esr.tar.bz2";
+      locale = "rm";
+      arch = "linux-x86_64";
+      sha256 = "92b00199c1c2b27567dce33ec4b782eae778baceec8f25cca634a0feb3c26901";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ro/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ro";
+      arch = "linux-x86_64";
+      sha256 = "874f5cd02709478561e005e5ed902c602ce9218ebacc5097816377b58d014e55";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ru/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ru";
+      arch = "linux-x86_64";
+      sha256 = "bc5e5aa0769f6273d1de113c0f8ab92fb93030bc4721ace954ec06d94351838e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sk";
+      arch = "linux-x86_64";
+      sha256 = "0300518b53382b710c4aade4813c8666f89c64a7f9bc4816782141126508bada";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sl";
+      arch = "linux-x86_64";
+      sha256 = "42bc03ec649b3f5a4d774a1ae7c6f7a6900634cbf77507daf94dda8dae0cabbb";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sq/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sq";
+      arch = "linux-x86_64";
+      sha256 = "5c1c03f5d19706f2cc4a24c55305c67a65812dd6e835ca99a9b3d61824fe3afb";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sr";
+      arch = "linux-x86_64";
+      sha256 = "419349e07a5b8b3b0a9dce2f585a4faafec368fbdd16e7a32fb3063a4e5998a3";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sv-SE/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sv-SE";
+      arch = "linux-x86_64";
+      sha256 = "093a96a329a4b51fa8d1bfb16b3e9e9b7311f54146dfd9ea62bf0522fbc53987";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/th/thunderbird-128.9.2esr.tar.bz2";
+      locale = "th";
+      arch = "linux-x86_64";
+      sha256 = "a010c2ae76a00fcad6369c3df36cd74debfe32a311d30f7b6181832373420700";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/tr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "tr";
+      arch = "linux-x86_64";
+      sha256 = "943511923a37304493f326e3b1568cfd301f62cf7e88c1e0ef111be55b318cf5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/uk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "uk";
+      arch = "linux-x86_64";
+      sha256 = "94f8328389b51c72456808483dc90562b7579cea41cc138f5e03050de861b538";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/uz/thunderbird-128.9.2esr.tar.bz2";
+      locale = "uz";
+      arch = "linux-x86_64";
+      sha256 = "ff7d7dc0981ed84b6d87fd2ed54869198e935dea9c78c5fb673ee87e0f8c1cb1";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/vi/thunderbird-128.9.2esr.tar.bz2";
+      locale = "vi";
+      arch = "linux-x86_64";
+      sha256 = "b103568da22674e02369b9c90b33fc857f546a00d5ed0399766cc57a1e338b08";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/zh-CN/thunderbird-128.9.2esr.tar.bz2";
+      locale = "zh-CN";
+      arch = "linux-x86_64";
+      sha256 = "e2fe71b1273b956a4266c80ec3a7172fa092b06b7a8073dd86159371e0e94bae";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/zh-TW/thunderbird-128.9.2esr.tar.bz2";
+      locale = "zh-TW";
+      arch = "linux-x86_64";
+      sha256 = "26520d3ae666780db773a2ccd1d0ad0e2b994818d4a7d3cbb8f6ebe270a7d04e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/af/thunderbird-128.9.2esr.tar.bz2";
+      locale = "af";
+      arch = "linux-i686";
+      sha256 = "6d0d4bf4a1b709185609fc7ea910712fee98673f39a057940d627f3f859f5cbe";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ar/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ar";
+      arch = "linux-i686";
+      sha256 = "4380e84b48ac58733aa4bd3eee3ea1189b9bccc8ea452f564668643f713f472f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ast/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ast";
+      arch = "linux-i686";
+      sha256 = "a9e3f8db99044541a5525821bb4da0b6e88e5907e4ae3695ea2a795daa1a0e52";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/be/thunderbird-128.9.2esr.tar.bz2";
+      locale = "be";
+      arch = "linux-i686";
+      sha256 = "140ab2418316724b8bcfe47540fb14b6126f4cde156e98593b3a77fc50d7f3b1";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/bg/thunderbird-128.9.2esr.tar.bz2";
+      locale = "bg";
+      arch = "linux-i686";
+      sha256 = "f55043551abf7dd1024ad99b2ace9e4348a4c297fc43de2cb0eb7ed5830ee700";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/br/thunderbird-128.9.2esr.tar.bz2";
+      locale = "br";
+      arch = "linux-i686";
+      sha256 = "1f706bdeae7e3fd1276d0122bfe0b59af59a8fbd7ff29553396e4bb9443430d8";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ca/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ca";
+      arch = "linux-i686";
+      sha256 = "594775b8bd1af2480f366636adf44133ae5fb54cb5abf717e84b7ca7f66b860f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cak/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cak";
+      arch = "linux-i686";
+      sha256 = "2fc2d907c0d941c7af74bdd2278bd4ffbca295dfd1547c7e12af44734b25cd07";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cs/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cs";
+      arch = "linux-i686";
+      sha256 = "4685a385d0051d4095c438d732d0a13762e70b92af2b0bcc035560267554c0b6";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cy/thunderbird-128.9.2esr.tar.bz2";
+      locale = "cy";
+      arch = "linux-i686";
+      sha256 = "5aec56a54e6f74527496941cd2ace3bad36f4ef5c35f419d82ca5b042778bb7e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/da/thunderbird-128.9.2esr.tar.bz2";
+      locale = "da";
+      arch = "linux-i686";
+      sha256 = "2247fbc1cb4d2ceea411220901e169bc0957291a4bddfab424bc6792198d2763";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/de/thunderbird-128.9.2esr.tar.bz2";
+      locale = "de";
+      arch = "linux-i686";
+      sha256 = "0d2ae8f5e2da6b286387bed76b6d28d6b0ccf1910d631012742b5c58a0b32aa7";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/dsb/thunderbird-128.9.2esr.tar.bz2";
+      locale = "dsb";
+      arch = "linux-i686";
+      sha256 = "39cb6de6209daa752eb54fe9538f98a099f1430999402ced063c5463455641dd";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/el/thunderbird-128.9.2esr.tar.bz2";
+      locale = "el";
+      arch = "linux-i686";
+      sha256 = "dff84142810c597e18d548feb32d4f5e5595da47b5a6f5cb8b6e96ad8f1e2d8d";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-CA/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-CA";
+      arch = "linux-i686";
+      sha256 = "9e84515f768a865f0308d6ba079a022d796aaf96d3a653a3f21706ddab860ec5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-GB/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-GB";
+      arch = "linux-i686";
+      sha256 = "982a5e3a60a96ebfe93f4d11327c22a1c7dc07d158f3dd51ff382996c9561b9f";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-US/thunderbird-128.9.2esr.tar.bz2";
+      locale = "en-US";
+      arch = "linux-i686";
+      sha256 = "77d58dc23f24d42db2fa7756991a4fd7954d8a8dabafd3ab10e4f95465e908f3";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-AR/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-AR";
+      arch = "linux-i686";
+      sha256 = "e51db4457a9a1eb30c1e1bf4aeb679e08a529178c7a25a4b6060403ef4822198";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-ES/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-ES";
+      arch = "linux-i686";
+      sha256 = "1f136f3e70124fcdc8efb8253c85e27c758432646f981c375d758291888ddefa";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-MX/thunderbird-128.9.2esr.tar.bz2";
+      locale = "es-MX";
+      arch = "linux-i686";
+      sha256 = "f017e992b6ddfaeb8871fe93cb1f4f86b0fe9a8a5bf8d05126b0056fa85034bd";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/et/thunderbird-128.9.2esr.tar.bz2";
+      locale = "et";
+      arch = "linux-i686";
+      sha256 = "638d265b2f86aee9fc0343d3f447bcb4aa541a7bca6063e13a5ca242c3dfe1b0";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/eu/thunderbird-128.9.2esr.tar.bz2";
+      locale = "eu";
+      arch = "linux-i686";
+      sha256 = "65bdb8323fd6b8380a619d2fb77194b143a7a1486402357721ba713fa53d4873";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fi/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fi";
+      arch = "linux-i686";
+      sha256 = "089e72e19e9e95f0a80e0b3f889c3dc927ed4689733d3997ab4e07192b7b4613";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fr";
+      arch = "linux-i686";
+      sha256 = "d02f0260abfa7cf6d5de86e862db957e7ab7f058870039dd0f78a6ae76a30fbe";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fy-NL/thunderbird-128.9.2esr.tar.bz2";
+      locale = "fy-NL";
+      arch = "linux-i686";
+      sha256 = "441520418225cbfe7d52daef87149289c8a2b9e7a348eb527449ae519456b130";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ga-IE/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ga-IE";
+      arch = "linux-i686";
+      sha256 = "4954fecffc9134f7ec422db2324b3b202f63b2ee856d5f580528b53adc88d17c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/gd/thunderbird-128.9.2esr.tar.bz2";
+      locale = "gd";
+      arch = "linux-i686";
+      sha256 = "2042c5cabadec8d05e8a9339c7927f97c290067431d7e2395136abd44a58850d";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/gl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "gl";
+      arch = "linux-i686";
+      sha256 = "4c3b9326505fdd233a7f23446ad00798ace67021de3f1a9589f84c616b7cf6b0";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/he/thunderbird-128.9.2esr.tar.bz2";
+      locale = "he";
+      arch = "linux-i686";
+      sha256 = "784a968dcddbcb21770b7c73782b61a7ce181aa2dd91b0b10b18c60547df4f36";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hr";
+      arch = "linux-i686";
+      sha256 = "7a599e61584bd86bd92de1a0939d5bb00b04393291d94d54ab4b3eacd7003399";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hsb/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hsb";
+      arch = "linux-i686";
+      sha256 = "084a1218d9bb4d8ff592848811581c9dcef36129597500efd4f941ac450d204e";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hu/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hu";
+      arch = "linux-i686";
+      sha256 = "37510ca117ac9f15bc61a116a3aa55c6da1c6cc5543975cd2449df3e58a27091";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hy-AM/thunderbird-128.9.2esr.tar.bz2";
+      locale = "hy-AM";
+      arch = "linux-i686";
+      sha256 = "b88b00b8468bff3fb327a32ec505b5b335d03a9b5b5511ee8c28b392d5888f32";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/id/thunderbird-128.9.2esr.tar.bz2";
+      locale = "id";
+      arch = "linux-i686";
+      sha256 = "4767274386cc5aad9e7632d9e0d12bdd093e971b162ce23de1dd489bfc9af2d6";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/is/thunderbird-128.9.2esr.tar.bz2";
+      locale = "is";
+      arch = "linux-i686";
+      sha256 = "b89381d8fb5b73272bb31eb33cd8fe917ec7f3f480d2a6faa252848ad85f2610";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/it/thunderbird-128.9.2esr.tar.bz2";
+      locale = "it";
+      arch = "linux-i686";
+      sha256 = "643d59b59b983dc863ccb3801bcdf64237e8f8d5e5c6a6205cc0aa073b2b329c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ja/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ja";
+      arch = "linux-i686";
+      sha256 = "e8be6e2b502d5d6cf7c6cfb0cb55fb9c59f9559d3f3b2b3c8843501f87723683";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ka/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ka";
+      arch = "linux-i686";
+      sha256 = "71d0d092470f2e8cb70256770830dfa5c474e3597b1f5f72e9b9ec3d2ed4d737";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/kab/thunderbird-128.9.2esr.tar.bz2";
+      locale = "kab";
+      arch = "linux-i686";
+      sha256 = "1e010def386dc00e4ba8317c382b2db251109d9245d4f2b6a2c42a212e0be935";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/kk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "kk";
+      arch = "linux-i686";
+      sha256 = "cbf76587bc7262b554b83566c63c4bb19a7ecdcd84cbb2585ef7ea11a2a1b8aa";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ko/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ko";
+      arch = "linux-i686";
+      sha256 = "4a12e048ad3e2d366cfb9fa4613cef30bfd346dbd04304ec22d6b93a5a758869";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/lt/thunderbird-128.9.2esr.tar.bz2";
+      locale = "lt";
+      arch = "linux-i686";
+      sha256 = "3fb97a63f7a5b6693fdbc8ac4de4b96fc5938586854353febd9f889978df5467";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/lv/thunderbird-128.9.2esr.tar.bz2";
+      locale = "lv";
+      arch = "linux-i686";
+      sha256 = "afc25ba8857040b3d72d47ee1a461bfbd7eaf7cf6dd83f98cc979aaf6945740a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ms/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ms";
+      arch = "linux-i686";
+      sha256 = "72210013e9a29c780f9a70a712b1672bdbbfc7ab4b0bc782b3ddd8c0a2bdaca1";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nb-NO/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nb-NO";
+      arch = "linux-i686";
+      sha256 = "3776faef5142ea86deb03c88fcb31b129a725a87473311b6a0c762306fc3218b";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nl";
+      arch = "linux-i686";
+      sha256 = "16342df841db75db99fe595587bc24bf2250dee4f716ebee039317fbfb9ba20d";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nn-NO/thunderbird-128.9.2esr.tar.bz2";
+      locale = "nn-NO";
+      arch = "linux-i686";
+      sha256 = "498a696f70d647dcb9a371c16a18c700007fb4bbda2542ae3d9bcecf28095842";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pa-IN/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pa-IN";
+      arch = "linux-i686";
+      sha256 = "d27f7f5aaa16d133fbf03d9b2795e1428974061e3c81af3e3342ee784dc0b787";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pl";
+      arch = "linux-i686";
+      sha256 = "f41281c9747b34ada507eb879194ac87583ee05e329169515e960386ea961545";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pt-BR/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pt-BR";
+      arch = "linux-i686";
+      sha256 = "eb7c125afa47911856ea7cb40808e0ad19334b7e1a66276ff85a8b4f56855db4";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pt-PT/thunderbird-128.9.2esr.tar.bz2";
+      locale = "pt-PT";
+      arch = "linux-i686";
+      sha256 = "3bce587020ea6d5f05510033e8bd1b424e180e0361d5eb2e906de1583783d70c";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/rm/thunderbird-128.9.2esr.tar.bz2";
+      locale = "rm";
+      arch = "linux-i686";
+      sha256 = "18404d2a3b10273e3a288782eec15f2ff0bd866ce12f2c1ca70e3ecf9e58809a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ro/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ro";
+      arch = "linux-i686";
+      sha256 = "401fb9524b6dc8f5547fe1e61d7f96a02dee5939950c971790370cea05f65519";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ru/thunderbird-128.9.2esr.tar.bz2";
+      locale = "ru";
+      arch = "linux-i686";
+      sha256 = "b9e3849896c1e65494572a878d3b6209e613215b54b622800509a94a4e873e02";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sk";
+      arch = "linux-i686";
+      sha256 = "abb7bd8ee676c1a5278ed4a71b7399391a3e129b3de68f23569f8fd90fae6347";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sl/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sl";
+      arch = "linux-i686";
+      sha256 = "20f9f46aa8e6d540c15ee526ba8b3541b9261b41034ebc6041fadc13fd25cd79";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sq/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sq";
+      arch = "linux-i686";
+      sha256 = "9acda0361ead5f8574404986954b7787c6500d675339c13e53d07bba807bc16a";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sr";
+      arch = "linux-i686";
+      sha256 = "38a482e78a360897336d3437f8fa985b57f8622403da8278791ec9c7dc49e150";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sv-SE/thunderbird-128.9.2esr.tar.bz2";
+      locale = "sv-SE";
+      arch = "linux-i686";
+      sha256 = "f1e3d53361f5cf0a4ea32d7295089c3003d9fcf0c1b61d2a54e9c9bf9815b085";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/th/thunderbird-128.9.2esr.tar.bz2";
+      locale = "th";
+      arch = "linux-i686";
+      sha256 = "c64c8cd630336e02e5ceb11dbf61eeec11ff9054da653a93e8ad01d1d4d597c5";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/tr/thunderbird-128.9.2esr.tar.bz2";
+      locale = "tr";
+      arch = "linux-i686";
+      sha256 = "79c3f55b10d47b3f2979acd5fa35af8c87cd463afd20fb8132ae9488f2aad8e4";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/uk/thunderbird-128.9.2esr.tar.bz2";
+      locale = "uk";
+      arch = "linux-i686";
+      sha256 = "b3f77bb30b22064f9f9aa6b236775d4443933e54b23bcb23d52d8a2fa971e7ec";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/uz/thunderbird-128.9.2esr.tar.bz2";
+      locale = "uz";
+      arch = "linux-i686";
+      sha256 = "a912700990447fda3b0396493f9971f4a23428af2c9e919f9cc5fd98ab111e50";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/vi/thunderbird-128.9.2esr.tar.bz2";
+      locale = "vi";
+      arch = "linux-i686";
+      sha256 = "807bc4eac07775d49f3c693b58efe5fd6da77c8c7a9a3facf242ee39ff014595";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/zh-CN/thunderbird-128.9.2esr.tar.bz2";
+      locale = "zh-CN";
+      arch = "linux-i686";
+      sha256 = "714a4625f206447255055b266d461d893fa5bae815515f2d3264a2c17da96101";
+    }
+    {
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/zh-TW/thunderbird-128.9.2esr.tar.bz2";
+      locale = "zh-TW";
+      arch = "linux-i686";
+      sha256 = "bc007c2673b5903a9d532081e063194201f163348c5ad1c80c13cd05e55048ba";
+    }
+  ];
+}
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 4e91a406cc57..12bf7f3fdd0a 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "128.9.2esr";
+  version = "137.0.2";
   sources = [
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/af/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/af/thunderbird-137.0.2.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "aedc246acba5af959ba0413882aa149a458841ac254d62a1f5dafd3bdd9cc472";
+      sha256 = "ae5d7a38a1bb7d7c40ddfa1d0c9805705cf56240f1184618fe93b65894c10600";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ar/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ar/thunderbird-137.0.2.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "11fc9a81c124d723fe5cf13b7afd97915fff67ad88a0df3795524fc1895aea9a";
+      sha256 = "e0d3b8c4dec89d23840af72298da9ad6b4d491e506fc2286935a02aeb6986c62";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ast/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ast/thunderbird-137.0.2.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "cb8483973123002ae993ecfdccc2c548c8a88eea7a13556bf7b9cc6522710f5b";
+      sha256 = "cacb9092f8f7137e17389f2f60803cdda39b4bba2b8a8a369385458381b0a488";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/be/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/be/thunderbird-137.0.2.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "daf4fe4ff79cf2dd5bb6974d4b96b1023e48fcf858a47a6a2f80c9f94a241bf5";
+      sha256 = "01e22df0769f9539e117f2a54d47a21e103f8e6caf55a5b3f221994ef1045c32";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/bg/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/bg/thunderbird-137.0.2.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "1f75adfd5a34d349b7ff3498b74846d7f183dfeffe71c95898edbb1cdd347af5";
+      sha256 = "9fac89c39c2dc4951abf43a09745f6f5d36eee188c9922d3ef9b66c9847f4626";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/br/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/br/thunderbird-137.0.2.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "0099c80187ed38588577025c18a16f4a1f97d34358c1c141253acb8284c0d7b9";
+      sha256 = "28626768b1ef4fd9028d46e2b1b7d1c2b039a2f32814b82892da7d5e46a5b0c4";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ca/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ca/thunderbird-137.0.2.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "3dd450c1394d0511086fe359397f10ba2286f351a439debdf7243d372dd4e82a";
+      sha256 = "0c750eca6961a4fa50d5a4a9e1de1f1be679196f21781289f2d17c012ac35401";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cak/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cak/thunderbird-137.0.2.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "8be34e4111812242e66e26ce132aa5cfd4207f54c5f6b526177faba1040f7e5b";
+      sha256 = "e2a501cecc4e172d153cb925e2ef2b4d0ef6f30dd54103076ff3ee44dc35fdd2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cs/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cs/thunderbird-137.0.2.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "56287abaebf7a18f6bb4ccf6b211c3a484fc906ae0a95ff8a57bdb0c0dc610e7";
+      sha256 = "0449dcdf3bd206b682a99d79bb8eb95b92f46e1b8977c1da659838f5c433b83f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/cy/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/cy/thunderbird-137.0.2.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "b10d11edb5eea9d379ee46e91446d9ad0f4e13c51301fc3c86b1b3b29ce68544";
+      sha256 = "5180a1bf23a5fab9af458f366a188868792ebbbda024526be551f6a3da545628";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/da/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/da/thunderbird-137.0.2.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "4c2938e2e5d6f3a87332e2facb917e713dac353d1ea59a28ca8061595fc1ab10";
+      sha256 = "bacb26b2d47ae51978f177e5e2735c25f0692196fbec0195df0aed0be14c7f90";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/de/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/de/thunderbird-137.0.2.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "d4936702e75b71a18d36bc4f4c62a4f5bce75e4704ee9f968f4971466798b372";
+      sha256 = "702d8eac33a01b2de5cecccea98b518ae6e3d7c53fd3aa409cbe6a40200d0042";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/dsb/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/dsb/thunderbird-137.0.2.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "2aa5d5aa83026a49c4eb24f8ae7d918c1c82f1a5e0f3066b7041296479131c13";
+      sha256 = "6f044b1734f5e222c3ab1a605cbe7edabf79f3fa3492d4b0d9191c5399dac704";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/el/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/el/thunderbird-137.0.2.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "27057c8273f6783a7176959ae2fd19f8e2e2416cc29d64c7b64f30e83f091598";
+      sha256 = "0f30952f82ba4f29a1848e7f65f99c56588558e6cd76a8e991d0ffc092ad3065";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-CA/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-CA/thunderbird-137.0.2.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "103162be5b27f412b24174e98bb75e8d467ad49dfcdebefa0c75371da44be009";
+      sha256 = "4a51f57126732583213bca7b143759e3cfda49d1bdae00dbc83a92084fbd7ba6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-GB/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-GB/thunderbird-137.0.2.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "1b2c8555c69f52be42c6857944b02a04b6a91b9e2438dfd376b8215ae5e7ccf6";
+      sha256 = "b17e9015ca14d60dfe89295dca40d454646b63715773e99362d494c6b6a070d5";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/en-US/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/en-US/thunderbird-137.0.2.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "b32a370c7ccf9344493856a508845dd29c904ecbca9c1faa9c788a42a3d2d89f";
+      sha256 = "0ec67084fc238ec3c9c359e705f7e730a7adfe2376b20ad9020b94f8e109a035";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-AR/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-AR/thunderbird-137.0.2.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "d8b3f556e025d488d21d5483b7aa3b5648ddb3fca8fd3260f42e01d272febf35";
+      sha256 = "f61de8011dd94e1ec621e2b281c6e5a4b4f36f8b3c9a034ec90220c6c4f6b598";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-ES/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-ES/thunderbird-137.0.2.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "52060be7f02ea93ca75dd3514a791a7231e45ef688bd748f6e06b159ae346cec";
+      sha256 = "9558d3b3cb3da1fec0f267fe0582777884204ac16605bc49717134a16545a147";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/es-MX/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/es-MX/thunderbird-137.0.2.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "61e02c8ebbf26f6dbc1714d84a3fb87281a6c0c88ede9a81fc374b873ab886b5";
+      sha256 = "098164af16704687a0e38722e8fac1652b9d7e0f535ed2a7783aae16c3170876";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/et/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/et/thunderbird-137.0.2.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "c7b35b9b024c830897429ab8a7c3d0d55d8007ac1afd7bdd5981546772101325";
+      sha256 = "6d0976ebf8f66b79d4f21da174217d1610df670761874749461d07ddc4a8747a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/eu/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/eu/thunderbird-137.0.2.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "def113bfe9f855a2a4d898c493f84e95e5919ee9ebe46021fd35b8721f2547c8";
+      sha256 = "fe2a5302d8ec78d2a26387e866cc5ca79881d7765b1ca8bfe8a5652163460a2c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fi/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fi/thunderbird-137.0.2.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "7f60dfd652fffc015232ea0b03b4259d38cb553cc0bef83030d8e1695be6938d";
+      sha256 = "7908fa449c2cb699c3b33f2f507ca140f0cd9069e79622e2cd2c7a5b670b136a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fr/thunderbird-137.0.2.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "e6367e4afb84e73152fc8407001d1442d73356501f208f299d84f41b1ed01e17";
+      sha256 = "7502cd60b63f762edff89bec49772463ceafa9193fdd29e3194e14efeba3c600";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/fy-NL/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/fy-NL/thunderbird-137.0.2.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "9917344f3a065cad38b00f693971f6d9e86823046d55c7060c9b049086dcf998";
+      sha256 = "6c2bf9f223b89ac986d00b6d5ba547e0de45e90a201426d759371e1d50210a00";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ga-IE/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ga-IE/thunderbird-137.0.2.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "3afc13fdd4e4810e81e26bc54c5a44fe83c2235b65b2833fe1b6706bd2f4b139";
+      sha256 = "a4f1c4867865cd488044a14a1bd6b45124ead59c0d5f1f8597da26fb3191cc40";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/gd/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/gd/thunderbird-137.0.2.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "29d58e819ffc98c494d900b0a799d80f809274d7bb8ed36f36015c6aa4911521";
+      sha256 = "edc9f6ced184e1fe3a3c61b199844d327345be36f5497d7f43fa1b423de494b3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/gl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/gl/thunderbird-137.0.2.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "0af1c4a750c6f5eafe11f455de8e037228d89fc638de4f69cbc685fb42f9ba1a";
+      sha256 = "ad871ab290cc41aaffce75e11c7c1c4148f5ffa1c6417e784146a6f6d6e7fa70";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/he/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/he/thunderbird-137.0.2.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "fd3c05162bff13f8c0ab73d0be85c08ee75a93f7b2e57361bd224955eb40ec8f";
+      sha256 = "b826105ef00b6e04397657d8dd0a12410e3dae2dfdfc6562ac69306846b25e26";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hr/thunderbird-137.0.2.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "bbc60804dd01dc1b8b8ef7bcf6410401e0e3406e8248783573abc616099ef180";
+      sha256 = "a1ae8628e1073d7aafeb3b2f763c1cd35794e930d71865ebd4acefe825f99792";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hsb/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hsb/thunderbird-137.0.2.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "720a44c20fd9c6bf80d8dcba1f1d3704d222c9dd9ef394e2dff4ed2fe49ba779";
+      sha256 = "22a29aed60af3e22f182cae117a695b87f53ee9862211eb7baaa60c8c97ad408";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hu/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hu/thunderbird-137.0.2.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "03391b360918b4fa6a405a5522d82cfb3e68102b6a7ca2bcfbaaf84f1df175ab";
+      sha256 = "424122a45fa2f849cdecf1f0f5af4150b71c8c8f2bb2c224ad77c96b6acd77c8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/hy-AM/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/hy-AM/thunderbird-137.0.2.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "8d88f133d3499eefb1b4b01ee0ecd7c7a7e0dfd261d0662dc8fb449d66b2ceb8";
+      sha256 = "3848b8abecaa0920ba88f61053fe9281a36721c7a51a96622289d19a7c345815";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/id/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/id/thunderbird-137.0.2.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "03ba72e400152d8464cfdf8c115833229171fc517cdf7493b5b753744105f5de";
+      sha256 = "b6fad622eea4625914f8035e40123db1eefe3aeccf1f6d4542d0a7de236746da";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/is/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/is/thunderbird-137.0.2.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "13441515e3dfe06d9748abaebf0b982813550761f824f277dd70d991c06a9cca";
+      sha256 = "1667c03203e4494fb2527a1397e82dfcaf9ac3845584eb7b897ff5dcd75a87dc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/it/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/it/thunderbird-137.0.2.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "e942ead46e2ca5c82faf0a9c3d98ba1a54f22e21571b938bf0780501e76b2e88";
+      sha256 = "688e3a07d08b11cc0bc4eb6de6e329fdbcd31e66d12cfbdaa2d20932edde1ddc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ja/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ja/thunderbird-137.0.2.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "5423ab42fdeba564049cb97bfc4dc638cc8c07e34866ec19e16aeede83aaa937";
+      sha256 = "67d0c965445fd607c310552bce34eaffa109d15d03ad0e390d2452ab759e55bb";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ka/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ka/thunderbird-137.0.2.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "e1af08dadc08607a513fddd85a73cfeb31a9b7cdc697936fa623fb2d2191c50c";
+      sha256 = "0cc83d519010d5aca0a1088bbc6f9b6670848e15e633e1d1e830690615526719";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/kab/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/kab/thunderbird-137.0.2.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "b5da89621f22b454c6ce949811ea408f0a960d17a61db3ead0972277766ecfdf";
+      sha256 = "60a7ecbacdbe16f318b97b2f91e252950b4b53c6eb20dc42cedf4f1041d2a8c7";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/kk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/kk/thunderbird-137.0.2.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "62b9e71bfbc61f55a01d993b415eb8f3600180033714001b91642db194ad4c76";
+      sha256 = "de123dbe631c770989e513f99a12efdc1695f9ec30bdc7c9845b517bb01ebfb1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ko/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ko/thunderbird-137.0.2.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "e6b0bdd3f9c24a1fd703d33acf9087133f7e39281e8ff1ddc9ca402058fe2b5d";
+      sha256 = "0ff80afbcf5a12858f4c499f2f804e9df63dc131b6cc63a49b99c08082be20dd";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/lt/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/lt/thunderbird-137.0.2.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "93981c55695e5a1b957b2c26d9a8672b114aa39deb4aed150b90538b0bdde906";
+      sha256 = "daeb3c247d474068717c63de75476fef8bb2350ca7feb812281fdf3fefd13cdf";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/lv/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/lv/thunderbird-137.0.2.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "7062d9bc31ad8e09b9676df1ff3e6e21e56b2531c4e3b02d06451c0ac69b7006";
+      sha256 = "4dd2fa518588b7904ea00b9a6d5e77f347dd3f8ad2429d367c702c2ee0953523";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ms/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ms/thunderbird-137.0.2.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "95aec53cbe42d9c8690ad8c6d9bb73f9cad3f6d4aa9e8ed505b84c2206f03312";
+      sha256 = "eed23aff6bd123bbb4dd0c960831382317b94082b910d9283b526dd1282feb5f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nb-NO/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nb-NO/thunderbird-137.0.2.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "a016a592f41ebcb4c8fdc9d8cb589f5dd0027aef26799a2be600bb79b296c185";
+      sha256 = "5f87f61bfe721ee703df67a46af77ac4db5b580357bd86574b35187fef9d3278";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nl/thunderbird-137.0.2.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "d8c009cc0add26bd182b26275756cbf5e3d7ce6d10294b573efe850dddaf3112";
+      sha256 = "7f4843d4659394f64e10629d09c3773b34ee2267a5b6e5cc26a6ae34f0670edc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/nn-NO/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/nn-NO/thunderbird-137.0.2.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "b6e578de4e107e989f2339171e8e4076aad9d1e4257691cb5cd29b0971a0f696";
+      sha256 = "6a599c1e9d3985754f858895cdb79c87ab5fcba72d8da9d0f75e908771e41230";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pa-IN/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pa-IN/thunderbird-137.0.2.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "dbdbf3726d9f319348542d6e6a81fc48446b3f25bc856a0efa72b5330350f539";
+      sha256 = "26e79ba7cd9d7e26e8d678fb30da01ed064788bd3d10c29566a558e3e34ab732";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pl/thunderbird-137.0.2.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "955113ab1b3c70f1753a00fb16409c3259c30cd406882a5c6432f352e3017758";
+      sha256 = "44e75be88335d1149199e2c461d583f3284dd7b62cbd35776a28e0c51b82df19";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pt-BR/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pt-BR/thunderbird-137.0.2.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "36013c7d86f3d6e3a06defe59fc89956ecadbf818f3b4fdf8d9c96db8b9030ca";
+      sha256 = "7e0e82870fe8a7d3fd83fd1f88da6a98dafb3401a1ef366432a27ddc8846a6ce";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/pt-PT/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/pt-PT/thunderbird-137.0.2.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "7665f711c3f2ce910ec0fec70e88fc80fd11671825381a1f0bdbbba3d21fe641";
+      sha256 = "4b7bfe2966c997371c7b1839137989b1a9688f3c4de16051071920435738ad41";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/rm/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/rm/thunderbird-137.0.2.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "92b00199c1c2b27567dce33ec4b782eae778baceec8f25cca634a0feb3c26901";
+      sha256 = "9876da9d04088eba3cafccf37ea571767f799423122a34d25064f56ecce08e2c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ro/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ro/thunderbird-137.0.2.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "874f5cd02709478561e005e5ed902c602ce9218ebacc5097816377b58d014e55";
+      sha256 = "a2fffe1150f5909086d148bc2d08c5fa4e5a5559e0b9969f8a47cfa5c000741f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/ru/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/ru/thunderbird-137.0.2.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "bc5e5aa0769f6273d1de113c0f8ab92fb93030bc4721ace954ec06d94351838e";
+      sha256 = "3aa36619253ac6be7acabed21e3a8a93849f3d026832be8f5b4bd1e893b58bb8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sk/thunderbird-137.0.2.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "0300518b53382b710c4aade4813c8666f89c64a7f9bc4816782141126508bada";
+      sha256 = "37ce68e9f2d5f13aac3f4e754dd5d4e9e4024c900813b7ba188878dd870deff4";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sl/thunderbird-137.0.2.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "42bc03ec649b3f5a4d774a1ae7c6f7a6900634cbf77507daf94dda8dae0cabbb";
+      sha256 = "b486dcbdd0c355bbc6ec52f86e1b7485aff7bf06aeb6e3d26b317d2b0cc6dab6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sq/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sq/thunderbird-137.0.2.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "5c1c03f5d19706f2cc4a24c55305c67a65812dd6e835ca99a9b3d61824fe3afb";
+      sha256 = "ac7936bef469ac219b076fa52ac83926b0522ebdcd7d8e6f82def2b5d9386b37";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sr/thunderbird-137.0.2.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "419349e07a5b8b3b0a9dce2f585a4faafec368fbdd16e7a32fb3063a4e5998a3";
+      sha256 = "80750d623a49101cbaaf01a1541d6f56322ca98a1b5f116c1c3963c83f1b48d1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/sv-SE/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/sv-SE/thunderbird-137.0.2.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "093a96a329a4b51fa8d1bfb16b3e9e9b7311f54146dfd9ea62bf0522fbc53987";
+      sha256 = "57375a51504a94cdc6d91b32593a15153e411e192565de1b87187129bae87944";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/th/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/th/thunderbird-137.0.2.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "a010c2ae76a00fcad6369c3df36cd74debfe32a311d30f7b6181832373420700";
+      sha256 = "68b1c7c780bced5f8335b598d032355aaa407c0dac79d60163e90faf67a1e27b";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/tr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/tr/thunderbird-137.0.2.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "943511923a37304493f326e3b1568cfd301f62cf7e88c1e0ef111be55b318cf5";
+      sha256 = "9b2edade61a6a2b1186926a25a93af175c5182915c1ba7b372334b3732e612ea";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/uk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/uk/thunderbird-137.0.2.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "94f8328389b51c72456808483dc90562b7579cea41cc138f5e03050de861b538";
+      sha256 = "c266db47fbb6a26dbf8858b031407f01387f006292a32957284548b1ae30e7d8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/uz/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/uz/thunderbird-137.0.2.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "ff7d7dc0981ed84b6d87fd2ed54869198e935dea9c78c5fb673ee87e0f8c1cb1";
+      sha256 = "3d3f9ec9e559d805e4c625b3b58032ee554a88ae7cc9424deaba8e85f64e0308";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/vi/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/vi/thunderbird-137.0.2.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "b103568da22674e02369b9c90b33fc857f546a00d5ed0399766cc57a1e338b08";
+      sha256 = "a370e2206cc020487ced719e9395d4f15ebbbb012cd5cb46d30d8b54e910a238";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/zh-CN/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/zh-CN/thunderbird-137.0.2.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "e2fe71b1273b956a4266c80ec3a7172fa092b06b7a8073dd86159371e0e94bae";
+      sha256 = "5d539f1308df30a6f17bd4b138f9a4ebc1673fef7df47b741ce105b2a06abf8d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-x86_64/zh-TW/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-x86_64/zh-TW/thunderbird-137.0.2.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "26520d3ae666780db773a2ccd1d0ad0e2b994818d4a7d3cbb8f6ebe270a7d04e";
+      sha256 = "9a11f3a2b9db47846e090055da2d5a06a0acb9c67e27edd2c3e60dbb0e312b45";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/af/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/af/thunderbird-137.0.2.tar.xz";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "6d0d4bf4a1b709185609fc7ea910712fee98673f39a057940d627f3f859f5cbe";
+      sha256 = "f0dd8615c7b7a126c67e7a20aeadffb92e6e2b1d9a7d7c2fb2d3836406b82aca";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ar/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ar/thunderbird-137.0.2.tar.xz";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "4380e84b48ac58733aa4bd3eee3ea1189b9bccc8ea452f564668643f713f472f";
+      sha256 = "bdf52baa6e0e726e1c0849d88d0dcaf4e41f71e8002ef405c7fed9d9bcbf33ea";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ast/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ast/thunderbird-137.0.2.tar.xz";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "a9e3f8db99044541a5525821bb4da0b6e88e5907e4ae3695ea2a795daa1a0e52";
+      sha256 = "32c46e666cc2118810d2ed51ba30961b2c4b1796c882e13bf1653b9eba87d6b3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/be/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/be/thunderbird-137.0.2.tar.xz";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "140ab2418316724b8bcfe47540fb14b6126f4cde156e98593b3a77fc50d7f3b1";
+      sha256 = "75717aae6a3519d75702ce4e85213775d43fd35e4bfe0f2f3d21641e87dbf2c2";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/bg/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/bg/thunderbird-137.0.2.tar.xz";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "f55043551abf7dd1024ad99b2ace9e4348a4c297fc43de2cb0eb7ed5830ee700";
+      sha256 = "451c308d1ce2af29ac8b84fbc584fd803def2581c01376da61b06b390d1ed158";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/br/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/br/thunderbird-137.0.2.tar.xz";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "1f706bdeae7e3fd1276d0122bfe0b59af59a8fbd7ff29553396e4bb9443430d8";
+      sha256 = "f259ef04d2fb04a82eac78b33684de3fb33de17e2a5b99b6c31b220806a99cb6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ca/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ca/thunderbird-137.0.2.tar.xz";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "594775b8bd1af2480f366636adf44133ae5fb54cb5abf717e84b7ca7f66b860f";
+      sha256 = "e1e473934f1627450df0fe321465c31c966604ef50e49a58b208d2d078cec324";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cak/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cak/thunderbird-137.0.2.tar.xz";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "2fc2d907c0d941c7af74bdd2278bd4ffbca295dfd1547c7e12af44734b25cd07";
+      sha256 = "fc127649b2b9c6089719728f75e7f458bb53ce161e56b45eb17d44d8702ba7c6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cs/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cs/thunderbird-137.0.2.tar.xz";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "4685a385d0051d4095c438d732d0a13762e70b92af2b0bcc035560267554c0b6";
+      sha256 = "bd43d88883d7acc57b99d32e5f66bb81d187eeae5d125d843e2ac6ef1794cc5c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/cy/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/cy/thunderbird-137.0.2.tar.xz";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "5aec56a54e6f74527496941cd2ace3bad36f4ef5c35f419d82ca5b042778bb7e";
+      sha256 = "7debf3558a37130cfa86d9cd052f56e8fdccb65f9d12a1bbb17e69343c0755e7";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/da/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/da/thunderbird-137.0.2.tar.xz";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "2247fbc1cb4d2ceea411220901e169bc0957291a4bddfab424bc6792198d2763";
+      sha256 = "7cc4dd2befdd63e0a6f56983a60ab06737ca291a3c5f6f2d3bca1f1cc20d848e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/de/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/de/thunderbird-137.0.2.tar.xz";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "0d2ae8f5e2da6b286387bed76b6d28d6b0ccf1910d631012742b5c58a0b32aa7";
+      sha256 = "6413bababe4d376fb985050cf3cdb3b2e8697f9dd40f47dfe3b49bb97d22d139";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/dsb/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/dsb/thunderbird-137.0.2.tar.xz";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "39cb6de6209daa752eb54fe9538f98a099f1430999402ced063c5463455641dd";
+      sha256 = "af0aec455e9363acd6b040f3883bae4d4083fd94917db0aba7400346f65888f1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/el/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/el/thunderbird-137.0.2.tar.xz";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "dff84142810c597e18d548feb32d4f5e5595da47b5a6f5cb8b6e96ad8f1e2d8d";
+      sha256 = "f7b67c4e5bc22ba384f70d55f668eed3a37f6ae744e5d6c5ffb60abdc0fe9147";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-CA/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-CA/thunderbird-137.0.2.tar.xz";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "9e84515f768a865f0308d6ba079a022d796aaf96d3a653a3f21706ddab860ec5";
+      sha256 = "c1c3a77dd2b8ed6a7f99adc9054d8ce18af7d344a60be2d0d3b33ce624447fdf";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-GB/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-GB/thunderbird-137.0.2.tar.xz";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "982a5e3a60a96ebfe93f4d11327c22a1c7dc07d158f3dd51ff382996c9561b9f";
+      sha256 = "96271b334294eef59d80f6a9537f431a4ca7edde9de87aec6b33059f3e294403";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/en-US/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/en-US/thunderbird-137.0.2.tar.xz";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "77d58dc23f24d42db2fa7756991a4fd7954d8a8dabafd3ab10e4f95465e908f3";
+      sha256 = "0940febe5627b2bd3e9bf22fd8a7a50f9df801bde679fe733d15baba8ef503b6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-AR/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-AR/thunderbird-137.0.2.tar.xz";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "e51db4457a9a1eb30c1e1bf4aeb679e08a529178c7a25a4b6060403ef4822198";
+      sha256 = "f2fb8bcc6ae60fcf8ced844c76225291ddfcafbb08153d9dc3054a653a7aa5a1";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-ES/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-ES/thunderbird-137.0.2.tar.xz";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "1f136f3e70124fcdc8efb8253c85e27c758432646f981c375d758291888ddefa";
+      sha256 = "436ccaba77d91844f61ee7d6b1f718de8a4d2a33de1c52c143cff8ae96b4e75f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/es-MX/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/es-MX/thunderbird-137.0.2.tar.xz";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "f017e992b6ddfaeb8871fe93cb1f4f86b0fe9a8a5bf8d05126b0056fa85034bd";
+      sha256 = "dd384bad1f9bb4cf2adfc95fba180162938a565fd9b6d7132f96d94b3127b866";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/et/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/et/thunderbird-137.0.2.tar.xz";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "638d265b2f86aee9fc0343d3f447bcb4aa541a7bca6063e13a5ca242c3dfe1b0";
+      sha256 = "cc50c635c43cec81fe74b5cd752639d2eb2f38424420f2a61df96cc58c8757e0";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/eu/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/eu/thunderbird-137.0.2.tar.xz";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "65bdb8323fd6b8380a619d2fb77194b143a7a1486402357721ba713fa53d4873";
+      sha256 = "8762de548f2349d9a23cfe4e796ecfc3d41c3367de1f0b848c4fbb5a9689e647";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fi/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fi/thunderbird-137.0.2.tar.xz";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "089e72e19e9e95f0a80e0b3f889c3dc927ed4689733d3997ab4e07192b7b4613";
+      sha256 = "9371179b70826a5fe250f8d43f8abe40417ed45f2eb09929ece3bb94c8bb1e87";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fr/thunderbird-137.0.2.tar.xz";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "d02f0260abfa7cf6d5de86e862db957e7ab7f058870039dd0f78a6ae76a30fbe";
+      sha256 = "f09541985f41bdaa85bca6e516a6f2d12a6ee53dff8e66104935aacf8ec35d5f";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/fy-NL/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/fy-NL/thunderbird-137.0.2.tar.xz";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "441520418225cbfe7d52daef87149289c8a2b9e7a348eb527449ae519456b130";
+      sha256 = "e0273c98f2bcd78ac28d3200a6d23fc659902d319c246a1a3bf99dc37ca78530";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ga-IE/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ga-IE/thunderbird-137.0.2.tar.xz";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "4954fecffc9134f7ec422db2324b3b202f63b2ee856d5f580528b53adc88d17c";
+      sha256 = "6fb9b6c78270951b2e11ced2bfb629bd49ea3382c28503e087780ba4d8a9e76c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/gd/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/gd/thunderbird-137.0.2.tar.xz";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "2042c5cabadec8d05e8a9339c7927f97c290067431d7e2395136abd44a58850d";
+      sha256 = "148c840a6e1230e19adc9fc4149c45302411a410a2303587b01939920a4c12dd";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/gl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/gl/thunderbird-137.0.2.tar.xz";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "4c3b9326505fdd233a7f23446ad00798ace67021de3f1a9589f84c616b7cf6b0";
+      sha256 = "1b118445b22df9edbf62b344574c7de836687fc18581bdbd9950777b27a51e98";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/he/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/he/thunderbird-137.0.2.tar.xz";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "784a968dcddbcb21770b7c73782b61a7ce181aa2dd91b0b10b18c60547df4f36";
+      sha256 = "4aa4cbe802ff22537d8d8cba59ee8c86a5248e6eabea984a91985312df61074d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hr/thunderbird-137.0.2.tar.xz";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "7a599e61584bd86bd92de1a0939d5bb00b04393291d94d54ab4b3eacd7003399";
+      sha256 = "3f58b5033000415df754faed5108e1217ee3012d33c5a551fd0eaeb72787f5aa";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hsb/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hsb/thunderbird-137.0.2.tar.xz";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "084a1218d9bb4d8ff592848811581c9dcef36129597500efd4f941ac450d204e";
+      sha256 = "8aa886e0525985b0eac3dd4dfe8763747e5d6088f1acba7d10345f64e9f9f866";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hu/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hu/thunderbird-137.0.2.tar.xz";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "37510ca117ac9f15bc61a116a3aa55c6da1c6cc5543975cd2449df3e58a27091";
+      sha256 = "6b07d051705d6505036222f4bb5564591df6d3937699e00ce26d19f91a5fd841";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/hy-AM/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/hy-AM/thunderbird-137.0.2.tar.xz";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "b88b00b8468bff3fb327a32ec505b5b335d03a9b5b5511ee8c28b392d5888f32";
+      sha256 = "159ae407bb5b5b563b39027f93197f65adc41839c32fa123fba79446bc888e12";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/id/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/id/thunderbird-137.0.2.tar.xz";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "4767274386cc5aad9e7632d9e0d12bdd093e971b162ce23de1dd489bfc9af2d6";
+      sha256 = "121cef25930e31fe214b58e533a659c9e658b7534ac434de0d7270bd0f8d5edf";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/is/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/is/thunderbird-137.0.2.tar.xz";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "b89381d8fb5b73272bb31eb33cd8fe917ec7f3f480d2a6faa252848ad85f2610";
+      sha256 = "6f1a0ef5f9190fbef44a32e08f3407b9570f525477e23924c2a8dae777a4a7e3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/it/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/it/thunderbird-137.0.2.tar.xz";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "643d59b59b983dc863ccb3801bcdf64237e8f8d5e5c6a6205cc0aa073b2b329c";
+      sha256 = "4461fa1b25a2e6bd5c75ff245fa1944beba603eb5bca220e444eb4d048a44d2e";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ja/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ja/thunderbird-137.0.2.tar.xz";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "e8be6e2b502d5d6cf7c6cfb0cb55fb9c59f9559d3f3b2b3c8843501f87723683";
+      sha256 = "e52a165580718dd0ed49f9a8935b0edd47d5beb948c424ae58bef0924c02419a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ka/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ka/thunderbird-137.0.2.tar.xz";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "71d0d092470f2e8cb70256770830dfa5c474e3597b1f5f72e9b9ec3d2ed4d737";
+      sha256 = "e8d7124db5fcd1489b38dc721d7044cde60af8973c02d7b223907ad518c38033";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/kab/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/kab/thunderbird-137.0.2.tar.xz";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "1e010def386dc00e4ba8317c382b2db251109d9245d4f2b6a2c42a212e0be935";
+      sha256 = "a846f8dce95859b4a14e3bee8ce17d16b8219fe805115e3640e5d361153e4edd";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/kk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/kk/thunderbird-137.0.2.tar.xz";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "cbf76587bc7262b554b83566c63c4bb19a7ecdcd84cbb2585ef7ea11a2a1b8aa";
+      sha256 = "d1ff1117063726859c3ceedd99c7227d5651bee3c7f762c0133cf7718312179c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ko/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ko/thunderbird-137.0.2.tar.xz";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "4a12e048ad3e2d366cfb9fa4613cef30bfd346dbd04304ec22d6b93a5a758869";
+      sha256 = "14a200de5bdfad5b3a0e503bc68a5c33e982e853090a63d90b080c9f07e3372d";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/lt/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/lt/thunderbird-137.0.2.tar.xz";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "3fb97a63f7a5b6693fdbc8ac4de4b96fc5938586854353febd9f889978df5467";
+      sha256 = "a23e7a7f8ba1f344050639d15099cfc5dae5f7a92ecdad68a566f6107117d9e7";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/lv/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/lv/thunderbird-137.0.2.tar.xz";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "afc25ba8857040b3d72d47ee1a461bfbd7eaf7cf6dd83f98cc979aaf6945740a";
+      sha256 = "aef3ab2e7e4ecddbf8660470cac7614842a16d8fa286f1d16ebd2aa6e7e18df9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ms/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ms/thunderbird-137.0.2.tar.xz";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "72210013e9a29c780f9a70a712b1672bdbbfc7ab4b0bc782b3ddd8c0a2bdaca1";
+      sha256 = "cf0bc0cc209c094658b66dbab3968b06f76d3e911f4b369f8a3cbdfcf41b6a97";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nb-NO/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nb-NO/thunderbird-137.0.2.tar.xz";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "3776faef5142ea86deb03c88fcb31b129a725a87473311b6a0c762306fc3218b";
+      sha256 = "bc81cff91e3e5956a84993e653b9d6c733594237234a025adfa02586c55061d7";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nl/thunderbird-137.0.2.tar.xz";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "16342df841db75db99fe595587bc24bf2250dee4f716ebee039317fbfb9ba20d";
+      sha256 = "7c5ee0b960014e9bd3f45cedd135f70f0853d449420819392af70d3942afefa3";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/nn-NO/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/nn-NO/thunderbird-137.0.2.tar.xz";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "498a696f70d647dcb9a371c16a18c700007fb4bbda2542ae3d9bcecf28095842";
+      sha256 = "e4efc803bc2092490205ec76d06f59120fcd9f5c2830789a8b163a5ab6576a80";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pa-IN/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pa-IN/thunderbird-137.0.2.tar.xz";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "d27f7f5aaa16d133fbf03d9b2795e1428974061e3c81af3e3342ee784dc0b787";
+      sha256 = "3911687e953ff046df76f7e868877c7c418abbeebe77bd04d91e4b4fb6487e65";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pl/thunderbird-137.0.2.tar.xz";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "f41281c9747b34ada507eb879194ac87583ee05e329169515e960386ea961545";
+      sha256 = "9aaf6d5818cc1573d0ddf082824d6dbd44fd2b8cb21b86f74eea576fe1cf0422";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pt-BR/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pt-BR/thunderbird-137.0.2.tar.xz";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "eb7c125afa47911856ea7cb40808e0ad19334b7e1a66276ff85a8b4f56855db4";
+      sha256 = "9f629d7283bc69eeaa857b775c111ac6a0f1ce5cf9f38fa681e3c2bbd54da3cb";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/pt-PT/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/pt-PT/thunderbird-137.0.2.tar.xz";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "3bce587020ea6d5f05510033e8bd1b424e180e0361d5eb2e906de1583783d70c";
+      sha256 = "7c9ac18764da4bf253bdd9676f8338dfba29cc41f177829822f94807c9301c74";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/rm/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/rm/thunderbird-137.0.2.tar.xz";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "18404d2a3b10273e3a288782eec15f2ff0bd866ce12f2c1ca70e3ecf9e58809a";
+      sha256 = "680624f5b8f1c385911a93d9f2768c6d79e69c4aec8ce3483d135d041dc15e5a";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ro/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ro/thunderbird-137.0.2.tar.xz";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "401fb9524b6dc8f5547fe1e61d7f96a02dee5939950c971790370cea05f65519";
+      sha256 = "205b1795e12c42378f3adf7a6fa836890ff947ff0ce501dc2b9a2583249b9761";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/ru/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/ru/thunderbird-137.0.2.tar.xz";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "b9e3849896c1e65494572a878d3b6209e613215b54b622800509a94a4e873e02";
+      sha256 = "6063eb8440a86eb46b2b81970c05732330f308643b9d05ab5e7d6c4f125332ba";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sk/thunderbird-137.0.2.tar.xz";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "abb7bd8ee676c1a5278ed4a71b7399391a3e129b3de68f23569f8fd90fae6347";
+      sha256 = "4cff70dac85571595e8e955aff4b9018ba5df967fa4daf3af31c953371e3c9dd";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sl/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sl/thunderbird-137.0.2.tar.xz";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "20f9f46aa8e6d540c15ee526ba8b3541b9261b41034ebc6041fadc13fd25cd79";
+      sha256 = "5398642c216335c656459497213ef980578c6891881e5bf6dca4a5603beeb9a8";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sq/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sq/thunderbird-137.0.2.tar.xz";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "9acda0361ead5f8574404986954b7787c6500d675339c13e53d07bba807bc16a";
+      sha256 = "f7e30919e45e74daf12e2af5b7b36b180bc989cb9fed0c54c8fdd3b939c74c50";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sr/thunderbird-137.0.2.tar.xz";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "38a482e78a360897336d3437f8fa985b57f8622403da8278791ec9c7dc49e150";
+      sha256 = "a4504b464fbd73a133dea56601ccb63470ba23bb03b0409db2946ad629d127cb";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/sv-SE/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/sv-SE/thunderbird-137.0.2.tar.xz";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "f1e3d53361f5cf0a4ea32d7295089c3003d9fcf0c1b61d2a54e9c9bf9815b085";
+      sha256 = "7363aeb9a55babb603f46e2b0bf5772b026db1df9d9b24393b166f05ee9135fc";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/th/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/th/thunderbird-137.0.2.tar.xz";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "c64c8cd630336e02e5ceb11dbf61eeec11ff9054da653a93e8ad01d1d4d597c5";
+      sha256 = "6b297c6ddf991939c7c85e2f885ec86c87e1e4991476ad048be607b1588a0594";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/tr/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/tr/thunderbird-137.0.2.tar.xz";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "79c3f55b10d47b3f2979acd5fa35af8c87cd463afd20fb8132ae9488f2aad8e4";
+      sha256 = "906c98176c4326cbf047d168788993ab5376b0cc9a6de0c7dbfe383b2551d7b6";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/uk/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/uk/thunderbird-137.0.2.tar.xz";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "b3f77bb30b22064f9f9aa6b236775d4443933e54b23bcb23d52d8a2fa971e7ec";
+      sha256 = "bdcc09d5443160fef9f19cca15df1806b7765d19e28f8c68bab6857872f5533c";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/uz/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/uz/thunderbird-137.0.2.tar.xz";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "a912700990447fda3b0396493f9971f4a23428af2c9e919f9cc5fd98ab111e50";
+      sha256 = "04d3d5110e7112bb427da51f8a49c8574f6108a2f59052fd6ec26465d641b9d9";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/vi/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/vi/thunderbird-137.0.2.tar.xz";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "807bc4eac07775d49f3c693b58efe5fd6da77c8c7a9a3facf242ee39ff014595";
+      sha256 = "3209f5b180b436ec906906f4bfc1b8ed5ea844bcb04d5eaca1138e4fadac0481";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/zh-CN/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/zh-CN/thunderbird-137.0.2.tar.xz";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "714a4625f206447255055b266d461d893fa5bae815515f2d3264a2c17da96101";
+      sha256 = "b09bccc90b73c1d6129e6742960eba2997f4af7d6cfb3a34e95636dbc425ad18";
     }
     {
-      url = "http://archive.mozilla.org/pub/thunderbird/releases/128.9.2esr/linux-i686/zh-TW/thunderbird-128.9.2esr.tar.bz2";
+      url = "http://archive.mozilla.org/pub/thunderbird/releases/137.0.2/linux-i686/zh-TW/thunderbird-137.0.2.tar.xz";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "bc007c2673b5903a9d532081e063194201f163348c5ad1c80c13cd05e55048ba";
+      sha256 = "7a56de1924681479a56460025cc909abf0f1f66e6cb4ed4f23f6a120a4fb20b4";
     }
   ];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9eea324b9bb7..e00f1c02bb3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17725,13 +17725,25 @@ with pkgs;
   thunderbird-128-unwrapped = thunderbirdPackages.thunderbird-128;
   thunderbird-128 = wrapThunderbird thunderbirdPackages.thunderbird-128 { };
 
-  thunderbird-bin = wrapThunderbird thunderbird-bin-unwrapped {
+  thunderbird-bin = thunderbird-latest-bin;
+  thunderbird-latest-bin = wrapThunderbird thunderbird-latest-bin-unwrapped {
     applicationName = "thunderbird";
     pname = "thunderbird-bin";
     desktopName = "Thunderbird";
   };
-  thunderbird-bin-unwrapped = callPackage ../applications/networking/mailreaders/thunderbird-bin {
-    generated = import ../applications/networking/mailreaders/thunderbird-bin/release_sources.nix;
+  thunderbird-latest-bin-unwrapped =
+    callPackage ../applications/networking/mailreaders/thunderbird-bin
+      {
+        generated = import ../applications/networking/mailreaders/thunderbird-bin/release_sources.nix;
+      };
+  thunderbird-esr-bin = wrapThunderbird thunderbird-esr-bin-unwrapped {
+    applicationName = "thunderbird";
+    pname = "thunderbird-esr-bin";
+    desktopName = "Thunderbird";
+  };
+  thunderbird-esr-bin-unwrapped = callPackage ../applications/networking/mailreaders/thunderbird-bin {
+    generated = import ../applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix;
+    versionSuffix = "esr";
   };
 
   timbreid = callPackage ../applications/audio/pd-plugins/timbreid {
