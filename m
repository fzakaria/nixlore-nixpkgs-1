From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Mon, 17 Mar 2025 21:56:36 +0000
Message-ID: <385730.c2731024480@nixpkgs.nixlore.dev>
In-Reply-To: <385730@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#issuecomment-2731024480
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antonmosich 

I only see `with lib` in the `meta` block. Does this change look appropriate
```diff
  meta = {
    description = "ZeroMQ-based middleware for xeus";
    homepage = "https://github.com/jupyter-xeus/xeus-zmq";
    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ thomasjm ];
+    maintainers = [ lib.maintainers.thomasjm ];
    platforms = lib.platforms.all;
  };
```
Is there another

Also, would you like me to add the following line?
```diff
  propagatedBuildInputs = [ nlohmann_json ];

+  passthru.updateScript = nix-update-script { };

  meta = {
```

Thanks!
