From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Wed, 25 Sep 2024 14:29:34 +0000
Message-ID: <344310.c2374258155@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2374258155
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some relevant (I think) logs:

python312Packages.psycopg
=================================== FAILURES ===================================
[31m[1m___________________________ test_stop_after[asyncio] ___________________________[0m

aconn_cls = <class 'psycopg.AsyncConnection'>
aconn = <psycopg.AsyncConnection [IDLE] (database=psycopg) at 0x7fff7125a5d0>
dsn = 'host=/build/run/postgresql user=psycopg'

    [0m[37m@pytest[39;49;00m.mark.slow[90m[39;49;00m
    [94masync[39;49;00m [94mdef[39;49;00m [92mtest_stop_after[39;49;00m(aconn_cls, aconn, dsn):[90m[39;49;00m
        [94mawait[39;49;00m aconn.set_autocommit([94mTrue[39;49;00m)[90m[39;49;00m
        [94mawait[39;49;00m aconn.execute([33m"[39;49;00m[33mlisten foo[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
    [90m[39;49;00m
        [94masync[39;49;00m [94mdef[39;49;00m [92mnotifier[39;49;00m():[90m[39;49;00m
            [94masync[39;49;00m [94mwith[39;49;00m [94mawait[39;49;00m aconn_cls.connect(dsn, autocommit=[94mTrue[39;49;00m) [94mas[39;49;00m nconn:[90m[39;49;00m
                [94mawait[39;49;00m nconn.execute([33m"[39;49;00m[33mnotify foo, [39;49;00m[33m'[39;49;00m[33m1[39;49;00m[33m'[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
                [94mawait[39;49;00m asleep([94m0.1[39;49;00m)[90m[39;49;00m
                [94mawait[39;49;00m nconn.execute([33m"[39;49;00m[33mnotify foo, [39;49;00m[33m'[39;49;00m[33m2[39;49;00m[33m'[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
                [94mawait[39;49;00m asleep([94m0.1[39;49;00m)[90m[39;49;00m
                [94mawait[39;49;00m nconn.execute([33m"[39;49;00m[33mnotify foo, [39;49;00m[33m'[39;49;00m[33m3[39;49;00m[33m'[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
    [90m[39;49;00m
        worker = spawn(notifier)[90m[39;49;00m
        [94mtry[39;49;00m:[90m[39;49;00m
            ns = [94mawait[39;49;00m alist(aconn.notifies(timeout=[94m1.0[39;49;00m, stop_after=[94m2[39;49;00m))[90m[39;49;00m
            [94massert[39;49;00m [96mlen[39;49;00m(ns) == [94m2[39;49;00m[90m[39;49;00m
            [94massert[39;49;00m ns[[94m0[39;49;00m].payload == [33m"[39;49;00m[33m1[39;49;00m[33m"[39;49;00m[90m[39;49;00m
            [94massert[39;49;00m ns[[94m1[39;49;00m].payload == [33m"[39;49;00m[33m2[39;49;00m[33m"[39;49;00m[90m[39;49;00m
        [94mfinally[39;49;00m:[90m[39;49;00m
            [94mawait[39;49;00m gather(worker)[90m[39;49;00m
    [90m[39;49;00m
        ns = [94mawait[39;49;00m alist(aconn.notifies(timeout=[94m0.0[39;49;00m))[90m[39;49;00m
>       [94massert[39;49;00m [96mlen[39;49;00m(ns) == [94m1[39;49;00m[90m[39;49;00m
[1m[31mE       assert 0 == 1[0m
[1m[31mE        +  where 0 = len([])[0m

[1m[31mtests/test_notify_async.py[0m:171: AssertionError
[31m[1m_________________________________ test_ctrl_c __________________________________[0m

conn = <psycopg.Connection [IDLE] (database=psycopg) at 0x7fff6f525670>
dsn = 'host=/build/run/postgresql user=psycopg'

    [0m[37m@pytest[39;49;00m.mark.slow[90m[39;49;00m
    [37m@pytest[39;49;00m.mark.subprocess[90m[39;49;00m
    [37m@pytest[39;49;00m.mark.skipif([90m[39;49;00m
        sys.platform == [33m"[39;49;00m[33mwin32[39;49;00m[33m"[39;49;00m, reason=[33m"[39;49;00m[33mdon[39;49;00m[33m'[39;49;00m[33mt know how to Ctrl-C on Windows[39;49;00m[33m"[39;49;00m[90m[39;49;00m
    )[90m[39;49;00m
    [37m@pytest[39;49;00m.mark.crdb([33m"[39;49;00m[33mskip[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
    [94mdef[39;49;00m [92mtest_ctrl_c[39;49;00m(conn, dsn):[90m[39;49;00m
        [90m# https://github.com/psycopg/psycopg/issues/543[39;49;00m[90m[39;49;00m
        conn.autocommit = [94mTrue[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        APPNAME = [33m"[39;49;00m[33mtest_ctrl_c[39;49;00m[33m"[39;49;00m[90m[39;49;00m
        script = [33mf[39;49;00m[33m"""[39;49;00m[33m\[39;49;00m
    [33mimport asyncio[39;49;00m[33m[39;49;00m
    [33mimport psycopg[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33masync def main():[39;49;00m[33m[39;49;00m
    [33m    async with await psycopg.AsyncConnection.connect([39;49;00m[33m[39;49;00m
    [33m        [39;49;00m[33m{[39;49;00mdsn[33m!r}[39;49;00m[33m, application_name=[39;49;00m[33m{[39;49;00mAPPNAME[33m!r}[39;49;00m[33m[39;49;00m
    [33m    ) as conn:[39;49;00m[33m[39;49;00m
    [33m        await conn.execute([39;49;00m[33m"[39;49;00m[33mselect pg_sleep(5)[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33masyncio.run(main())[39;49;00m[33m[39;49;00m
    [33m"""[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m sys.platform == [33m"[39;49;00m[33mwin32[39;49;00m[33m"[39;49;00m:[90m[39;49;00m
            creationflags = sp.CREATE_NEW_PROCESS_GROUP[90m[39;49;00m
            sig = signal.CTRL_C_EVENT[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            creationflags = [94m0[39;49;00m[90m[39;49;00m
            sig = signal.SIGINT[90m[39;49;00m
    [90m[39;49;00m
        proc = [94mNone[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        [94mdef[39;49;00m [92mrun_process[39;49;00m():[90m[39;49;00m
            [94mnonlocal[39;49;00m proc[90m[39;49;00m
            proc = sp.Popen([90m[39;49;00m
                [sys.executable, [33m"[39;49;00m[33m-s[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33m-c[39;49;00m[33m"[39;49;00m, script],[90m[39;49;00m
                creationflags=creationflags,[90m[39;49;00m
                stderr=sp.PIPE,[90m[39;49;00m
            )[90m[39;49;00m
            proc.communicate()[90m[39;49;00m
    [90m[39;49;00m
        t = threading.Thread(target=run_process)[90m[39;49;00m
        t.start()[90m[39;49;00m
    [90m[39;49;00m
        [94mfor[39;49;00m i [95min[39;49;00m [96mrange[39;49;00m([94m20[39;49;00m):[90m[39;49;00m
            cur = conn.execute([90m[39;49;00m
                [33m"[39;49;00m[33mselect pid from pg_stat_activity where application_name = [39;49;00m[33m%s[39;49;00m[33m"[39;49;00m, (APPNAME,)[90m[39;49;00m
            )[90m[39;49;00m
            rec = cur.fetchone()[90m[39;49;00m
            [94mif[39;49;00m rec:[90m[39;49;00m
                pid = rec[[94m0[39;49;00m][90m[39;49;00m
                [94mbreak[39;49;00m[90m[39;49;00m
            time.sleep([94m0.1[39;49;00m)[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            [94massert[39;49;00m [94mFalse[39;49;00m, [33m"[39;49;00m[33mprocess didn[39;49;00m[33m'[39;49;00m[33mt start?[39;49;00m[33m"[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        t0 = time.time()[90m[39;49;00m
        [94massert[39;49;00m proc[90m[39;49;00m
        proc.send_signal(sig)[90m[39;49;00m
        proc.wait()[90m[39;49;00m
    [90m[39;49;00m
        [94mfor[39;49;00m i [95min[39;49;00m [96mrange[39;49;00m([94m20[39;49;00m):[90m[39;49;00m
            cur = conn.execute([33m"[39;49;00m[33mselect 1 from pg_stat_activity where pid = [39;49;00m[33m%s[39;49;00m[33m"[39;49;00m, (pid,))[90m[39;49;00m
            [94mif[39;49;00m [95mnot[39;49;00m cur.fetchone():[90m[39;49;00m
                [94mbreak[39;49;00m[90m[39;49;00m
            time.sleep([94m0.1[39;49;00m)[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            [94massert[39;49;00m [94mFalse[39;49;00m, [33m"[39;49;00m[33mprocess didn[39;49;00m[33m'[39;49;00m[33mt stop?[39;49;00m[33m"[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        t1 = time.time()[90m[39;49;00m
>       [94massert[39;49;00m t1 - t0 < [94m1.0[39;49;00m[90m[39;49;00m
[1m[31mE       assert (1727268923.519567 - 1727268918.354055) < 1.0[0m

[1m[31mtests/test_concurrency_async.py[0m:273: AssertionError
=================================== XPASSES ====================================
[36m[1m=========================== short test summary info ============================[0m
[33mSKIPPED[0m [1] tests/test_gevent.py:8: could not import 'gevent': No module named 'gevent'
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:48: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:117: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:129: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:28: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:93: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:59: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:81: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:141: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:70: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/dbapi20_tpc.py:105: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_windows.py:8: windows only test
[33mSKIPPED[0m [27] tests/fix_pq.py:46: only for libpq >= 17
[33mSKIPPED[0m [1] tests/test_cursor_common.py:175: RawCursor has no query parse cache
[33mSKIPPED[0m [8] tests/_test_cursor.py:40: RawCursor only supports positional placeholders
[33mSKIPPED[0m [1] tests/test_transaction_async.py:91: not applicable
[33mSKIPPED[0m [1] tests/test_cursor_common_async.py:173: RawCursor has no query parse cache
[33mSKIPPED[0m [1] tests/test_transaction.py:92: not applicable
[33mSKIPPED[0m [2] tests/crdb/test_cursor_async.py:25: only for CockroachDB
[33mSKIPPED[0m [1] tests/test_prepared_async.py:181: Python-only debug conn
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:48: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:21: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:42: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:58: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:16: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:30: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection_async.py:36: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy_async.py:23: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:93: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy_async.py:134: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy_async.py:70: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy_async.py:149: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:165: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:81: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:38: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:106: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy_async.py:117: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:48: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:59: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy_async.py:178: only for CockroachDB
[33mSKIPPED[0m [1] tests/test_tpc_async.py:86: prepared transactions disabled in the database
[33mSKIPPED[0m [3] tests/test_tpc_async.py:230: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:61: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:248: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:150: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:125: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:161: prepared transactions disabled in the database
[33mSKIPPED[0m [3] tests/test_tpc_async.py:203: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:283: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:22: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:44: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:291: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:191: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:263: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc_async.py:108: prepared transactions disabled in the database
[33mSKIPPED[0m [2] tests/crdb/test_cursor.py:26: only for CockroachDB
[33mSKIPPED[0m [3] tests/test_connection.py:637: async test only
[33mSKIPPED[0m [1] tests/test_connection.py:355: async test only
[33mSKIPPED[0m [7] tests/fix_pq.py:46: only for libpq < 14
[33mSKIPPED[0m [1] tests/pq/test_pq.py:28: condition: not os.environ.get('PSYCOPG_TEST_WANT_LIBPQ_IMPORT')
[33mSKIPPED[0m [1] tests/pq/test_pq.py:21: condition: not os.environ.get('PSYCOPG_TEST_WANT_LIBPQ_BUILD')
[33mSKIPPED[0m [6] tests/types/test_shapely.py:103: can't create extension postgis: extension "postgis" is not available
DETAIL:  Could not open extension control file "/nix/store/1gax5xs6h1b70gk7z274kx4qh04hsn96-postgresql-16.4/share/postgresql/extension/postgis.control": No such file or directory.
HINT:  The extension must first be installed on the system where PostgreSQL is running.
[33mSKIPPED[0m [2] tests/types/test_shapely.py:136: can't create extension postgis: extension "postgis" is not available
DETAIL:  Could not open extension control file "/nix/store/1gax5xs6h1b70gk7z274kx4qh04hsn96-postgresql-16.4/share/postgresql/extension/postgis.control": No such file or directory.
HINT:  The extension must first be installed on the system where PostgreSQL is running.
[33mSKIPPED[0m [1] tests/types/test_shapely.py:88: can't create extension postgis: extension "postgis" is not available
DETAIL:  Could not open extension control file "/nix/store/1gax5xs6h1b70gk7z274kx4qh04hsn96-postgresql-16.4/share/postgresql/extension/postgis.control": No such file or directory.
HINT:  The extension must first be installed on the system where PostgreSQL is running.
[33mSKIPPED[0m [1] tests/test_generators.py:20: test connection needs no password
[33mSKIPPED[0m [3] tests/fix_pq.py:46: only for libpq < 12
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:48: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:36: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:30: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:22: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:42: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:58: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_connection.py:17: only for CockroachDB
[33mSKIPPED[0m [1] tests/test_tpc.py:154: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:65: prepared transactions disabled in the database
[33mSKIPPED[0m [3] tests/test_tpc.py:206: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:26: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:90: prepared transactions disabled in the database
[33mSKIPPED[0m [3] tests/test_tpc.py:228: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:112: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:48: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:165: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:195: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:129: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:275: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:257: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:283: prepared transactions disabled in the database
[33mSKIPPED[0m [1] tests/test_tpc.py:244: prepared transactions disabled in the database
[33mSKIPPED[0m [2] tests/pool/test_pool_common.py:641: async test only
[33mSKIPPED[0m [3] tests/fix_pq.py:46: only for libpq < 10
[33mSKIPPED[0m [1] tests/pool/test_pool_null.py:447: async test only
[33mSKIPPED[0m [1] tests/test_prepared.py:182: Python-only debug conn
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:82: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy.py:135: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:164: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy.py:24: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:60: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:94: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy.py:118: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:39: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy.py:71: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:49: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:107: only for CockroachDB
[33mSKIPPED[0m [2] tests/crdb/test_copy.py:150: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_copy.py:177: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_adapt.py:59: only for CockroachDB
[33mSKIPPED[0m [3] tests/crdb/test_adapt.py:17: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_adapt.py:71: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_adapt.py:33: only for CockroachDB
[33mSKIPPED[0m [1] tests/pq/test_pgconn.py:635: condition: sys.platform == 'linux'
[33mSKIPPED[0m [1] tests/test_connection_async.py:725: sync test only
[33mSKIPPED[0m [1] tests/test_connection_async.py:377: sync test only
[33mSKIPPED[0m [1] tests/test_connection_async.py:773: sync test only
[33mSKIPPED[0m [4] tests/test_sql.py:409: not a superuser
[33mSKIPPED[0m [1] tests/pool/test_pool.py:935: async test only
[33mSKIPPED[0m [1] tests/crdb/test_conninfo.py:14: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_conninfo.py:6: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_conninfo.py:19: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_conninfo.py:10: only for CockroachDB
[33mSKIPPED[0m [1] tests/crdb/test_no_crdb.py:14: prepared transactions disabled in the database
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestInterval::test_load_interval_intervalstyle[iso_8601-1d,1s-1 day 1 sec][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestInterval::test_load_interval_intervalstyle[postgres_verbose-1d,1s-1 day 1 sec][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestInterval::test_load_interval_intervalstyle[sql_standard-1d,1s-1 day 1 sec][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[DMY-German-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[DMY-Postgres-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[MDY-Postgres-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[YMD-German-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[MDY-German-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[MDY-SQL-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[YMD-Postgres-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[YMD-SQL-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_datetime.py::[1mTestDateTimeTz::test_load_datetimetz_tzname[DMY-SQL-2000,1,1~2-2000-01-01][0m
[33mXFAIL[0m tests/types/test_string.py::[1mtest_quote_percent[0m
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-int8multirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-nummultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-datemultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-tsmultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-tstzmultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-tstzmultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-datemultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-int4multirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-nummultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-int4multirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array_with_cast[b-int8multirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_multirange.py::[1mtest_dump_builtin_array[b-tsmultirange][0m - can't dump array of untyped binary multirange without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-int4range][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-numrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-tsrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-int8range][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-tsrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-tstzrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-int4range][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-daterange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-daterange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-tstzrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array[b-numrange][0m - can't dump an array of untyped binary range without cast
[33mXFAIL[0m tests/types/test_range.py::[1mtest_dump_builtin_array_with_cast[b-int8range][0m - can't dump an array of untyped binary range without cast
[33mXPASS[0m tests/test_errors.py::[1mtest_diag_survives_cursor[0m - Something with Exceptions, C, Python 3.12
[33mXPASS[0m tests/test_connection.py::[1mtest_connection_warn_close[0m - Something with Exceptions, C, Python 3.12
[31mFAILED[0m tests/test_notify_async.py::[1mtest_stop_after[asyncio][0m - assert 0 == 1
[31mFAILED[0m tests/test_concurrency_async.py::[1mtest_ctrl_c[0m - assert (1727268923.519567 - 1727268918.354055) < 1.0
[31m= [31m[1m2 failed[0m, [32m4954 passed[0m, [33m197 skipped[0m, [33m452 deselected[0m, [33m37 xfailed[0m, [33m2 xpassed[0m[31m in 279.56s (0:04:39)[0m[31m =[0m

python311Packages.gdal logs
=================================== FAILURES ===================================
[31m[1m____________________________ test_vsiaz_fake_write _____________________________[0m

    def test_vsiaz_fake_write():

        if gdaltest.webserver_port == 0:
            pytest.skip()

        gdal.VSICurlClearCache()

        # Test creation of BlockBob
        f = gdal.VSIFOpenExL(
            "/vsiaz/test_copy/file.tif",
            "wb",
            0,
            ["Content-Encoding=bar", "x-ms-client-request-id=REQUEST_ID"],
        )
        assert f is not None

        handler = webserver.SequentialHandler()

        def method(request):
            h = request.headers
            if (
                "Authorization" not in h
                or h["Authorization"]
                != "SharedKey myaccount:QQv1veT5YQPRSJz8rymEvH2VBNNXnlGnqQhRLAu+MII="
                or "Expect" not in h
                or h["Expect"] != "100-continue"
                or "Content-Length" not in h
                or h["Content-Length"] != "40000"
                or "x-ms-date" not in h
                or h["x-ms-date"] != "my_timestamp"
                or "x-ms-blob-type" not in h
                or h["x-ms-blob-type"] != "BlockBlob"
                or "Content-Type" not in h
                or h["Content-Type"] != "image/tiff"
                or "Content-Encoding" not in h
                or h["Content-Encoding"] != "bar"
                or "x-ms-client-request-id" not in h
                or h["x-ms-client-request-id"] != "REQUEST_ID"
            ):
                sys.stderr.write("Bad headers: %s\n" % str(h))
                request.send_response(403)
                return

            request.protocol_version = "HTTP/1.1"
            request.wfile.write("HTTP/1.1 100 Continue\r\n\r\n".encode("ascii"))
            content = request.rfile.read(40000).decode("ascii")
            if len(content) != 40000:
                sys.stderr.write("Bad headers: %s\n" % str(request.headers))
                request.send_response(403)
                request.send_header("Content-Length", 0)
                request.end_headers()
                return
            request.send_response(201)
            request.send_header("Content-Length", 0)
            request.end_headers()

        handler.add("PUT", "/azure/blob/myaccount/test_copy/file.tif", custom_method=method)
        with webserver.install_http_handler(handler):
            ret = gdal.VSIFWriteL("x" * 35000, 1, 35000, f)
            ret += gdal.VSIFWriteL("x" * 5000, 1, 5000, f)
            if ret != 40000:
                gdal.VSIFCloseL(f)
                pytest.fail(ret)
            gdal.VSIFCloseL(f)

        # Simulate illegal read
        f = gdal.VSIFOpenL("/vsiaz/test_copy/file.tif", "wb")
        assert f is not None
        with gdal.quiet_errors():
            ret = gdal.VSIFReadL(1, 1, f)
        assert not ret
        gdal.VSIFCloseL(f)

        # Simulate illegal seek
        f = gdal.VSIFOpenL("/vsiaz/test_copy/file.tif", "wb")
        assert f is not None
        with gdal.quiet_errors():
            ret = gdal.VSIFSeekL(f, 1, 0)
        assert ret != 0
        gdal.VSIFCloseL(f)

        # Simulate failure when putting BlockBob
        f = gdal.VSIFOpenL("/vsiaz/test_copy/file.tif", "wb")
        assert f is not None

        handler = webserver.SequentialHandler()

        def method(request):
            request.protocol_version = "HTTP/1.1"
            request.send_response(403)
            request.send_header("Content-Length", 0)
            request.end_headers()

        handler.add("PUT", "/azure/blob/myaccount/test_copy/file.tif", custom_method=method)

        if gdal.VSIFSeekL(f, 0, 0) != 0:
            gdal.VSIFCloseL(f)
            pytest.fail()

        gdal.VSIFWriteL("x" * 35000, 1, 35000, f)

        if gdal.VSIFTellL(f) != 35000:
            gdal.VSIFCloseL(f)
            pytest.fail()

        if gdal.VSIFSeekL(f, 35000, 0) != 0:
            gdal.VSIFCloseL(f)
            pytest.fail()

        if gdal.VSIFSeekL(f, 0, 1) != 0:
            gdal.VSIFCloseL(f)
            pytest.fail()
        if gdal.VSIFSeekL(f, 0, 2) != 0:
            gdal.VSIFCloseL(f)
            pytest.fail()

        if gdal.VSIFEofL(f) != 0:
            gdal.VSIFCloseL(f)
            pytest.fail()

        with webserver.install_http_handler(handler):
            with gdal.quiet_errors():
                ret = gdal.VSIFCloseL(f)
            if ret == 0:
                gdal.VSIFCloseL(f)
                pytest.fail(ret)

        # Simulate creation of BlockBob over an existing blob of incompatible type
        f = gdal.VSIFOpenL("/vsiaz/test_copy/file.tif", "wb")
        assert f is not None

        handler = webserver.SequentialHandler()
        handler.add("PUT", "/azure/blob/myaccount/test_copy/file.tif", 409)
        handler.add("DELETE", "/azure/blob/myaccount/test_copy/file.tif", 202)
        handler.add("PUT", "/azure/blob/myaccount/test_copy/file.tif", 201)
        with webserver.install_http_handler(handler):
            gdal.VSIFCloseL(f)

        # Test creation of AppendBlob
        with gdal.config_option("VSIAZ_CHUNK_SIZE_BYTES", "10", thread_local=False):
            f = gdal.VSIFOpenExL(
                "/vsiaz/test_copy/file.tif", "wb", 0, ["x-ms-client-request-id=REQUEST_ID"]
            )
        assert f is not None

        handler = webserver.SequentialHandler()

        def method(request):
            h = request.headers
            if (
                "Authorization" not in h
                or h["Authorization"]
                != "SharedKey myaccount:DCVvJjXpnSkpAbuzpZU+ZnAiIo2Jy2oh8xyrHoU3ygw="
                or "Content-Length" not in h
                or h["Content-Length"] != "0"
                or "x-ms-date" not in h
                or h["x-ms-date"] != "my_timestamp"
                or "x-ms-blob-type" not in h
                or h["x-ms-blob-type"] != "AppendBlob"
                or "x-ms-client-request-id" not in h
                or h["x-ms-client-request-id"] != "REQUEST_ID"
            ):
                sys.stderr.write("Bad headers: %s\n" % str(h))
                request.send_response(403)
                return

            request.protocol_version = "HTTP/1.1"
            request.send_response(201)
            request.send_header("Content-Length", 0)
            request.end_headers()

        handler.add("PUT", "/azure/blob/myaccount/test_copy/file.tif", custom_method=method)

        def method(request):
            h = request.headers
            if (
                "Content-Length" not in h
                or h["Content-Length"] != "10"
                or "x-ms-date" not in h
                or h["x-ms-date"] != "my_timestamp"
                or "x-ms-blob-type"
                in h  #  specifying x-ms-blob-type here does not work with Azurite
                or "x-ms-blob-condition-appendpos" not in h
                or h["x-ms-blob-condition-appendpos"] != "0"
            ):
                sys.stderr.write("Bad headers: %s\n" % str(h))
                request.send_response(403)
                return

            request.protocol_version = "HTTP/1.1"
            content = request.rfile.read(10).decode("ascii")
            if content != "0123456789":
                sys.stderr.write("Bad headers: %s\n" % str(request.headers))
                request.send_response(403)
                request.send_header("Content-Length", 0)
                request.end_headers()
                return
            request.send_response(201)
            request.send_header("Content-Length", 0)
            request.end_headers()

        handler.add(
            "PUT",
            "/azure/blob/myaccount/test_copy/file.tif?comp=appendblock",
            custom_method=method,
        )

        def method(request):
            h = request.headers
            if (
                "Content-Length" not in h
                or h["Content-Length"] != "6"
                or "x-ms-date" not in h
                or h["x-ms-date"] != "my_timestamp"
                or "x-ms-blob-type" not in h
                or h["x-ms-blob-type"] != "AppendBlob"
                or "x-ms-blob-condition-appendpos" not in h
                or h["x-ms-blob-condition-appendpos"] != "10"
            ):
                sys.stderr.write("Bad headers: %s\n" % str(h))
                request.send_response(403)
                return

            request.protocol_version = "HTTP/1.1"
            content = request.rfile.read(6).decode("ascii")
            if content != "abcdef":
                sys.stderr.write("Bad headers: %s\n" % str(request.headers))
                request.send_response(403)
                request.send_header("Content-Length", 0)
                request.end_headers()
                return
            request.send_response(201)
            request.send_header("Content-Length", 0)
            request.end_headers()

        handler.add(
            "PUT",
            "/azure/blob/myaccount/test_copy/file.tif?comp=appendblock",
            custom_method=method,
        )

        with webserver.install_http_handler(handler):
            ret = gdal.VSIFWriteL("0123456789abcdef", 1, 16, f)
            if ret != 16:
                gdal.VSIFCloseL(f)
>               pytest.fail(ret)

[1m[31m/build/source/build/autotest/gcore/vsiaz.py[0m:700:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <[AttributeError("'Failed' object has no attribute 'msg'") raised in repr()] Failed object at 0x7fff5a5ffe80>
msg = 0, pytrace = True

    def __init__(self, msg: str | None = None, pytrace: bool = True) -> None:
        if msg is not None and not isinstance(msg, str):
            error_msg = (  # type: ignore[unreachable]
                "{} expected string as 'msg' parameter, got '{}' instead.\n"
                "Perhaps you meant to use a mark?"
            )
>           raise TypeError(error_msg.format(type(self).__name__, type(msg).__name__))
[1m[31mE           TypeError: Failed expected string as 'msg' parameter, got 'int' instead.[0m
[1m[31mE           Perhaps you meant to use a mark?[0m

[1m[31m/nix/store/80fi9yhb3ln1wnpgf8k2vp98399gj0xz-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/outcomes.py[0m:28: TypeError
----------------------------- Captured stderr call -----------------------------
ERROR 1: PUT of /vsiaz/test_copy/file.tif failed
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m gcore/vsiaz.py::[1mtest_vsiaz_fake_write[0m - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
Perhaps you meant to use a mark?
[31m= [31m[1m1 failed[0m, [32m12790 passed[0m, [33m1418 skipped[0m, [33m6 deselected[0m, [33m6 xfailed[0m[31m in 452.06s (0:07:32)[0m[31m =[0m
100 - done.
