From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 1.0.2 -> 1.1.0
Date: Tue, 14 Jan 2025 18:15:53 +0000
Message-ID: <367257.c2590771041@nixpkgs.nixlore.dev>
In-Reply-To: <367257@nixpkgs.nixlore.dev>
References: <367257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367257#issuecomment-2590771041
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems ekam depends on the precise bytes of encoded data.
```
-static const ::capnp::_::AlignedData<22> b_ac7096ff8cfc9dce = {
-  {   0,   0,   0,   0,   5,   0,   6,   0,
+static const ::capnp::_::AlignedData<23> b_ac7096ff8cfc9dce = {
+  {   0,   0,   0,   0,   6,   0,   6,   0,
     206, 157, 252, 140, 255, 150, 112, 172,
      16,   0,   0,   0,   5,   0,   1,   3,
     129,  78,  48, 184, 123, 125, 248, 189,
       0,   0,   0,   0,   0,   0,   0,   0,
       0,   0,   0,   0,   0,   0,   0,   0,
+      0,   0,   0,   0,   0,   0,   0,   0,
      21,   0,   0,   0,  18,   1,   0,   0,
      37,   0,   0,   0,   7,   0,   0,   0,
       0,   0,   0,   0,   0,   0,   0,   0,
@@ -91,7 +94,7 @@
 ::capnp::word const* const bp_ac7096ff8cfc9dce = b_ac7096ff8cfc9dce.words;
 #if !CAPNP_LITE
 const ::capnp::_::RawSchema s_ac7096ff8cfc9dce = {
-  0xac7096ff8cfc9dce, b_ac7096ff8cfc9dce.words, 22, nullptr, nullptr,
+  0xac7096ff8cfc9dce, b_ac7096ff8cfc9dce.words, 23, nullptr, nullptr,
   0, 0, nullptr, nullptr, nullptr, { &s_ac7096ff8cfc9dce, nullptr, nullptr, 0, 0, nullptr }, false
 };
```
Probably the test should be disabled. cc @garrison
