From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.2.3 -> 2025.4.1
Date: Tue, 06 May 2025 13:56:49 +0000
Message-ID: <403694.c2854680726@nixpkgs.nixlore.dev>
In-Reply-To: <403694@nixpkgs.nixlore.dev>
References: <403694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403694#issuecomment-2854680726
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get the service running like this, because of the following error during startup ([demo gist](https://gist.github.com/B4dM4n/615c73b304b0a20c91deeba22445e778)):
```
django.db.utils.ProgrammingError: invalid connection option "pool"
```
  Full Traceback
```
Traceback (most recent call last):
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 289, in ensure_connection
    self.connect()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 270, in connect
    self.connection = self.get_new_connection(conn_params)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_prometheus/db/backends/postgresql/base.py", line 9, in get_new_connection
    conn = super().get_new_connection(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_prometheus/db/common.py", line 45, in get_new_connection
    return super().get_new_connection(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/postgresql/base.py", line 275, in get_new_connection
    connection = self.Database.connect(**conn_params)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/psycopg/connection.py", line 117, in connect
    raise last_ex.with_traceback(None)
psycopg.ProgrammingError: invalid connection option "pool"
The above exception was the direct cause of the following exception:
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/manage.py", line 43, in <module>
    run_migrations()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/lifecycle/migrate.py", line 115, in run_migrations
    execute_from_command_line(["", "migrate_schemas"])
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
    utility.execute()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/core/management/__init__.py", line 436, in execute
    self.fetch_command(subcommand).run_from_argv(self.argv)
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/core/management/base.py", line 415, in run_from_argv
    self.execute(*args, **cmd_options)
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/core/management/base.py", line 461, in execute
    output = self.handle(*args, **options)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_tenants/management/commands/migrate_schemas.py", line 63, in handle
    executor.run_migrations(tenants=[self.PUBLIC_SCHEMA_NAME])
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_tenants/migration_executors/standard.py", line 11, in run_migrations
    run_migrations(self.args, self.options, self.codename, self.PUBLIC_SCHEMA_NAME)
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_tenants/migration_executors/base.py", line 49, in run_migrations
    migration_recorder.ensure_schema()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/migrations/recorder.py", line 65, in ensure_schema
    if self.has_table():
       ^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/migrations/recorder.py", line 57, in has_table
    with self.connection.cursor() as cursor:
         ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 330, in cursor
    return self._cursor()
           ^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_tenants/postgresql_backend/base.py", line 144, in _cursor
    cursor = super()._cursor()
             ^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 306, in _cursor
    self.ensure_connection()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 288, in ensure_connection
    with self.wrap_database_errors:
         ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/utils.py", line 91, in __exit__
    raise dj_exc_value.with_traceback(traceback) from exc_value
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 289, in ensure_connection
    self.connect()
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/base/base.py", line 270, in connect
    self.connection = self.get_new_connection(conn_params)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_prometheus/db/backends/postgresql/base.py", line 9, in get_new_connection
    conn = super().get_new_connection(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django_prometheus/db/common.py", line 45, in get_new_connection
    return super().get_new_connection(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/utils/asyncio.py", line 26, in inner
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/django/db/backends/postgresql/base.py", line 275, in get_new_connection
    connection = self.Database.connect(**conn_params)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nqxfmiz7b4fml9vdga9j9wp5mb7hf18j-python3-3.12.10-env/lib/python3.12/site-packages/psycopg/connection.py", line 117, in connect
    raise last_ex.with_traceback(None)
django.db.utils.ProgrammingError: invalid connection option "pool"
```
The new version is using Django PostgreSQL Connection Pools, which where introduced in version [5.1](https://docs.djangoproject.com/en/dev/releases/5.1/#postgresql-connection-pools), but the `django` package currently defaults to version 4.

To get it working, I needed to apply the following additional patch:
```diff
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index c4a88de97098..2599f9c3a336 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -159,28 +159,31 @@ let
   python = python312.override {
     self = python;
     packageOverrides = final: prev: {
+      django = final.django_5;
+
       django-tenants = prev.django-tenants.overrideAttrs {
-        version = "3.6.1-unstable-2024-01-11";
+        version = "3.7.0-unstable-2025-03-14";
         src = fetchFromGitHub {
           owner = "rissson";
           repo = "django-tenants";
-          rev = "a7f37c53f62f355a00142473ff1e3451bb794eca";
-          hash = "sha256-YBT0kcCfETXZe0j7/f1YipNIuRrcppRVh1ecFS3cvNo=";
+          rev = "156e53a6f5902d74b73dd9d0192fffaa2587a740";
+          hash = "sha256-xmhfPgCmcFr5axVV65fCq/AcV8ApRVvFVEpq3cQSVqo=";
         };
       };
-      # Use 3.14.0 until https://github.com/encode/django-rest-framework/issues/9358 is fixed.
-      # Otherwise applying blueprints/default/default-brand.yaml fails with:
-      #   authentik.flows.models.RelatedObjectDoesNotExist: FlowStageBinding has no target.
+
+      # Running authentik currently requires a custom version.
+      # Look in `pyproject.toml` for changes to the rev in the `[tool.uv.sources]` section.
+      # See https://github.com/goauthentik/authentik/pull/14057 for latest version bump.
       djangorestframework = prev.buildPythonPackage rec {
         pname = "djangorestframework";
-        version = "3.14.0";
+        version = "3.16.0";
         format = "setuptools";

         src = fetchFromGitHub {
-          owner = "encode";
+          owner = "authentik-community";
           repo = "django-rest-framework";
-          rev = version;
-          hash = "sha256-Fnj0n3NS3SetOlwSmGkLE979vNJnYE6i6xwVBslpNz4=";
+          rev = "896722bab969fabc74a08b827da59409cf9f1a4e";
+          hash = "sha256-YrEDEU3qtw/iyQM3CoB8wYx57zuPNXiJx6ZjrIwnCNU=";
         };

         propagatedBuildInputs = with final; [
@@ -195,10 +198,19 @@ let
           # optional tests
           coreapi
           django-guardian
+          inflection
           pyyaml
           uritemplate
         ];

+        disabledTests = [
+          "test_ignore_validation_for_unchanged_fields"
+          "test_invalid_inputs"
+          "test_shell_code_example_rendering"
+          "test_unique_together_condition"
+          "test_unique_together_with_source"
+        ];
+
         pythonImportsCheck = [ "rest_framework" ];
       };

````
