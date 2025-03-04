From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Tue, 04 Mar 2025 20:42:43 +0000
Message-ID: <386878.c2698857754@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#issuecomment-2698857754
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes seem to make the postgresql tests work, not sure I understand why these are required though:

```diff
diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
index f3aa0b0606..8d0e96a854 100644
--- a/nixos/tests/openbao-postgresql.nix
+++ b/nixos/tests/openbao-postgresql.nix
@@ -45,8 +45,10 @@
             CONSTRAINT pkey PRIMARY KEY (path, key)
           );
           CREATE INDEX parent_path_idx ON openbao_kv_store (parent_path);
+          ALTER TABLE openbao_kv_store OWNER TO openbaouser;

           GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO openbaouser;
+          GRANT CREATE ON SCHEMA public TO openbaouser;
         '';
       };
```
