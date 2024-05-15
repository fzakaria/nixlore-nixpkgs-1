From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.7.2 -> 2.8.5
Date: Wed, 15 May 2024 13:42:29 +0000
Message-ID: <311451.c2112576495@nixpkgs.nixlore.dev>
In-Reply-To: <311451@nixpkgs.nixlore.dev>
References: <311451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311451#issuecomment-2112576495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes our paperless test but the tests for django-auditlog fail for some reason. I think it tries to match color codes.

Didn't have the time to debug that further.

```
django-auditlog> Creating test database for alias 'default'...
django-auditlog> System check identified no issues (0 silenced).
django-auditlog> ........FF...F...................................................................................................................................................................................................................
django-auditlog> ======================================================================
django-auditlog> FAIL: test_nothing_to_migrate (auditlog_tests.test_two_step_json_migration.AuditlogMigrateJsonTest.test_nothing_to_migrate)
django-auditlog> ----------------------------------------------------------------------
django-auditlog> Traceback (most recent call last):
django-auditlog>   File "/build/source/auditlog_tests/test_two_step_json_migration.py", line 56, in test_nothing_to_migrate
django-auditlog>     self.assertEqual(outbuf, msg)
django-auditlog> AssertionError: '\x1b[32;1mAll records have been migrated.\x1b[0m' != 'All records have been migrated.'
django-auditlog> - All records have been migrated.
django-auditlog> ? -------                               ----
django-auditlog> + All records have been migrated.
django-auditlog>
django-auditlog>
django-auditlog> ======================================================================
django-auditlog> FAIL: test_nothing_to_migrate_with_conf_true (auditlog_tests.test_two_step_json_migration.AuditlogMigrateJsonTest.test_nothing_to_migrate_with_conf_true)
django-auditlog> ----------------------------------------------------------------------
django-auditlog> Traceback (most recent call last):
django-auditlog>   File "/nix/store/czybdd31jfw5sr3p2j2mfqzhh8grbjq2-python3.11-django-4.2.11/lib/python3.11/site-packages/django/test/utils.py", line 461, in inner
django-auditlog>     return func(*args, **kwargs)
django-auditlog>            ^^^^^^^^^^^^^^^^^^^^^
django-auditlog>   File "/build/source/auditlog_tests/test_two_step_json_migration.py", line 67, in test_nothing_to_migrate_with_conf_true
django-auditlog>     self.assertEqual(outbuf, msg)
django-auditlog> AssertionError: '\x1b[32;1mAll records have been migrated.[96 chars]lse.' != 'All records have been migrated.\nYou can [62 chars]lse.'
django-auditlog> - All records have been migrated.
django-auditlog> ? -------                               ----
django-auditlog> + All records have been migrated.
django-auditlog> - You can now set AUDITLOG_USE_TEXT_CHANGES_IF_JSON_IS_NOT_PRESENT to False.?                 -------                                                ----
django-auditlog> + You can now set AUDITLOG_USE_TEXT_CHANGES_IF_JSON_IS_NOT_PRESENT to False.
django-auditlog>
django-auditlog> ======================================================================
django-auditlog> FAIL: test_using_django_with_error (auditlog_tests.test_two_step_json_migration.AuditlogMigrateJsonTest.test_using_django_with_error)
django-auditlog> ----------------------------------------------------------------------
django-auditlog> Traceback (most recent call last):
django-auditlog>   File "/build/source/auditlog_tests/test_two_step_json_migration.py", line 172, in test_using_django_with_error
django-auditlog>     self.assertEqual(msg, errbuf)
django-auditlog> AssertionError: 'ValueError was raised while converting th[85 chars][14]' != '\x1b[31;1mValueError was raised while con[102 chars]b[0m'
django-auditlog> - ValueError was raised while converting the logs with these ids into json.They where not be included in this migration batch.
django-auditlog> + ValueError was raised while converting the logs with these ids into json.They where not be included in this migration batch.
django-auditlog> ? +++++++
django-auditlog> - [14]+ [14]
django-auditlog>
django-auditlog> ----------------------------------------------------------------------
django-auditlog> Ran 225 tests in 2.591s
django-auditlog>
django-auditlog> FAILED (failures=3)
django-auditlog> Destroying test database for alias 'default'...
django-auditlog> 2024-05-15 13:39:28.728 UTC [347] LOG:  checkpoint starting: immediate force wait
django-auditlog> 2024-05-15 13:39:28.780 UTC [347] LOG:  checkpoint complete: wrote 927 buffers (5.7%); 1 WAL file(s) added, 0 removed, 0 recycled; write=0.011 s, sync=0.033 s, total=0.052 s; sync files=308, longest=0.001 s, average=0.001 s; distance=9964 kB, estimate=9964 kB
```
