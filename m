From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Fri, 23 Aug 2024 02:46:14 +0000
Message-ID: <325857.c2306082273@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2306082273
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what's going on in the test runner:
```
> pstacks

________________________________________________
 ~~~~ 2c6644
    1 System.Threading.Monitor.Wait(Object, Int32)
    1 System.Threading.ManualResetEventSlim.Wait(Int32, CancellationToken)
    1 System.Threading.Tasks.Task.SpinThenBlockingWait(Int32, CancellationToken)
    1 System.Threading.Tasks.Task.InternalWaitCore(Int32, CancellationToken)
    1 System.Threading.Tasks.Task.Wait(Int32, CancellationToken)
    1 System.Threading.Tasks.Task.Wait()
    1 Microsoft.VisualStudio.TestPlatform.TestHost.DefaultEngineInvoker.Invoke(IDictionary<String,String>)
    1 Microsoft.VisualStudio.TestPlatform.TestHost.Program.Run(String[], UiLanguageOverride)
    1 Microsoft.VisualStudio.TestPlatform.TestHost.Program.Run(String[])
    1 Microsoft.VisualStudio.TestPlatform.TestHost.Program.Main(String[])


________________________________________________
      ~~~~ 2c6650
         1 System.Threading.Monitor.Wait(Object, Int32)
         1 System.Threading.ManualResetEventSlim.Wait(Int32, CancellationToken)
         1 System.Threading.ManualResetEventSlim.Wait(Int32)
         1 NUnit.Framework.Api.NUnitTestAssemblyRunner.WaitForCompletion(Int32)
         1 NUnit.Framework.Api.NUnitTestAssemblyRunner.Run(ITestListener, ITestFilter)
         1 NUnit.Framework.Api.FrameworkController.RunTests(Action<String>, String)
         1 System.Reflection.MethodBaseInvoker.InvokeDirectByRefWithFewArgs(Object, Span<Object>, BindingFlags)
         1 System.Reflection.MethodBaseInvoker.InvokeWithFewArgs(Object, BindingFlags, Binder, Object[], CultureInfo)
         1 NUnit.Engine.Drivers.NUnitNetStandardDriver.ExecuteMethod(MethodInfo, Object[])
         1 NUnit.Engine.Drivers.NUnitNetStandardDriver.ExecuteMethod(String, Type[], Object[])
         1 NUnit.Engine.Drivers.NUnitNetStandardDriver.Run(ITestEventListener, String)
         1 NUnit.Engine.Runners.DirectTestRunner.RunTests(ITestEventListener, TestFilter)
         1 NUnit.Engine.Runners.AbstractTestRunner.Run(ITestEventListener, TestFilter)
         1 NUnit.Engine.Runners.MasterTestRunner.RunTests(ITestEventListener, TestFilter)
         1 NUnit.Engine.Runners.MasterTestRunner.Run(ITestEventListener, TestFilter)
         1 NUnit.VisualStudio.TestAdapter.NUnitEngine.NUnitEngineAdapter.Run(ITestEventListener, TestFilter)
         1 NUnit.VisualStudio.TestAdapter.Execution.Run(TestFilter, DiscoveryConverter, NUnit3TestExecutor)
         1 NUnit.VisualStudio.TestAdapter.VsTestExecution.Run(TestFilter, DiscoveryConverter, NUnit3TestExecutor)
         1 NUnit.VisualStudio.TestAdapter.NUnit3TestExecutor.RunAssembly(String, IGrouping<String,TestCase>, TestFilter)
         1 NUnit.VisualStudio.TestAdapter.NUnit3TestExecutor.RunTests(IEnumerable<String>, IRunContext, IFrameworkHandle)
         1 Microsoft.VisualStudio.TestPlatform.Common.ExtensionDecorators.SerialTestRunDecorator.RunTests(IEnumerable<String>, IRunContext, IFrameworkHandle)
         1 Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Execution.RunTestsWithSources.InvokeExecutor(LazyExtension<ITestExecutor,ITestExecutorCapabilities>, Tuple<Uri,String>, RunContext, IFrameworkHandle)
         1 Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Execution.BaseRunTests.RunTestInternalWithExecutors(IEnumerable<Tuple<Uri,String>>, Int64)
         1 Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Execution.BaseRunTests.RunTestsInternal()
         1 Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Execution.BaseRunTests.RunTests()
         1 Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Execution.ExecutionManager.StartTestRun(Dictionary<String,IEnumerable<String>>, String, String, TestExecutionContext, ITestCaseEventsHandler, IInternalTestRunEventsHandler)
         1 Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestHandler+<>c__DisplayClass45_4.<OnMessageReceived>b__3()
         1 Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestHandler+<>c.ctor>b__31_2(Action)
         1 Microsoft.VisualStudio.TestPlatform.Utilities.JobQueue<System.__Canon>.SafeProcessJob(__Canon)
         1 Microsoft.VisualStudio.TestPlatform.Utilities.JobQueue<System.__Canon>.BackgroundJobProcessor(String)
         1 Microsoft.VisualStudio.TestPlatform.Utilities.JobQueue<System.__Canon>.ctor>b__16_0()
      ~~~~ 2c6658
         1 System.Threading.Monitor.Wait(Object, Int32)
         1 System.Threading.ManualResetEventSlim.Wait(Int32, CancellationToken)
         1 System.Threading.ManualResetEventSlim.Wait()
         1 Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestHandler.ProcessRequests(ITestHostManagerFactory)
         1 Microsoft.VisualStudio.TestPlatform.TestHost.DefaultEngineInvoker+<>c__DisplayClass21_0.<StartProcessingAsync>b__0()
    2 System.Threading.ExecutionContext.RunInternal(ExecutionContext, ContextCallback, Object)
    2 System.Threading.Tasks.Task.ExecuteWithThreadLocal(Task ByRef, Thread)


________________________________________________
 ~~~~ 2c6652
    1 System.Threading.WaitHandle.WaitOneNoCheck(Int32)
    1 System.Threading.PortableThreadPool+GateThread.GateThreadStart()


________________________________________________
 ~~~~ 2c6653
    1 System.Threading.WaitHandle.WaitAnyMultiple(ReadOnlySpan<SafeWaitHandle>, Int32)
    1 System.Threading.PortableThreadPool+WaitThread.WaitThreadStart()


________________________________________________
      ~~~~ 2c6654
         1 Interop+Sys.Poll(SafeHandle, PollEvents, Int32, PollEvents ByRef)
         1 System.Net.Sockets.SocketPal.Poll(SafeSocketHandle, Int32, SelectMode, Boolean ByRef)
         1 System.Net.Sockets.Socket.Poll(Int32, SelectMode)
         1 Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TcpClientExtensions.MessageLoopAsync(TcpClient, ICommunicationChannel, Action<Exception>, CancellationToken)
         1 Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketClient.<OnServerConnected>b__16_0()
         1 System.Threading.Tasks.Task<System.__Canon>.InnerInvoke()
         1 System.Threading.ExecutionContext.RunFromThreadPoolDispatchLoop(Thread, ExecutionContext, ContextCallback, Object)
         1 System.Threading.Tasks.Task.ExecuteWithThreadLocal(Task ByRef, Thread)
         1 System.Threading.ThreadPoolWorkQueue.Dispatch()
      ~~~~ 2ce964,2ce993,2cea0c
         3 System.Threading.LowLevelLifoSemaphore.WaitNative(SafeWaitHandle, Int32)
         3 System.Threading.LowLevelLifoSemaphore.WaitForSignal(Int32)
         3 System.Threading.LowLevelLifoSemaphore.Wait(Int32, Boolean)
    4 System.Threading.PortableThreadPool+WorkerThread.WorkerThreadStart()


________________________________________________
 ~~~~ 2c6655
    1 System.Threading.WaitHandle.WaitOneNoCheck(Int32)
    1 System.Threading.TimerQueue.TimerThread()


________________________________________________
 ~~~~ 2c6657
    1 System.Net.Sockets.SocketAsyncEngine.EventLoop()


________________________________________________
      ~~~~ 2c67f1
         1 System.Threading.ManualResetEventSlim.Wait(Int32, CancellationToken)
         1 System.Threading.ManualResetEventSlim.Wait(Int32)
         1 NUnit.Framework.Internal.Execution.EventQueue.Dequeue(Boolean)
         1 NUnit.Framework.Internal.Execution.EventPump.PumpThreadProc()
      ~~~~ 2c67f2
         1 System.Threading.Thread.Join()
         1 ARMeilleure.Translation.Translator.Execute(ExecutionContext, UInt64)
         1 Ryujinx.Tests.Cpu.CpuTest.ExecuteOpcodes(Boolean)
         1 Ryujinx.Tests.Cpu.CpuTest.SingleOpcode(UInt32, UInt64, UInt64, UInt64, UInt64, UInt64, V128, V128, V128, V128, V128, V128, V128, V128, Boolean, Boolean, Boolean, Boolean, Int32, Int32, Boolean)
         1 Ryujinx.Tests.Cpu.CpuTestCcmpImm.Ccmp_64bit(UInt32, UInt64, UInt32, UInt32, UInt32)
         1 (dynamicClass).Ccmp_64bit(Object, Span<Object>)
         1 System.Reflection.MethodBaseInvoker.InvokeWithManyArgs(Object, BindingFlags, Binder, Object[], CultureInfo)
         1 NUnit.Framework.Internal.Reflect.InvokeMethod(MethodInfo, Object, Object[])
         1 NUnit.Framework.Internal.MethodWrapper.Invoke(Object, Object[])
         1 NUnit.Framework.Internal.Commands.TestMethodCommand.InvokeTestMethod(TestExecutionContext)
         1 NUnit.Framework.Internal.Commands.TestMethodCommand.RunTestMethod(TestExecutionContext)
         1 NUnit.Framework.Internal.Commands.TestMethodCommand.Execute(TestExecutionContext)
         1 NUnit.Framework.Internal.Commands.BeforeAndAfterTestCommand+<>c__DisplayClass1_0.<Execute>b__0()
         1 NUnit.Framework.Internal.Commands.DelegatingTestCommand.RunTestMethodInThreadAbortSafeZone(TestExecutionContext, Action)
         1 NUnit.Framework.Internal.Commands.BeforeAndAfterTestCommand.Execute(TestExecutionContext)
         1 NUnit.Framework.Internal.Execution.SimpleWorkItem+<>c__DisplayClass4_0.<PerformWork>b__0()
         1 NUnit.Framework.Internal.ContextUtils+<>c__DisplayClass1_0<System.__Canon>.<DoIsolated>b__0(Object)
         1 System.Threading.ExecutionContext.RunInternal(ExecutionContext, ContextCallback, Object)
         1 NUnit.Framework.Internal.ContextUtils.DoIsolated(ContextCallback, Object)
         1 NUnit.Framework.Internal.ContextUtils.DoIsolated(Func<__Canon>)
         1 NUnit.Framework.Internal.Execution.SimpleWorkItem.PerformWork()
         1 NUnit.Framework.Internal.Execution.WorkItem.RunOnCurrentThread()
         1 NUnit.Framework.Internal.Execution.WorkItem.Execute()
         1 NUnit.Framework.Internal.Execution.ParallelWorkItemDispatcher.Dispatch(WorkItem, ParallelExecutionStrategy)
         1 NUnit.Framework.Internal.Execution.ParallelWorkItemDispatcher.Dispatch(WorkItem)
         1 NUnit.Framework.Internal.Execution.CompositeWorkItem.RunChildren()
         1 NUnit.Framework.Internal.Execution.CompositeWorkItem.PerformWork()
         1 NUnit.Framework.Internal.Execution.WorkItem.RunOnCurrentThread()
         1 NUnit.Framework.Internal.Execution.WorkItem.Execute()
         1 NUnit.Framework.Internal.Execution.ParallelWorkItemDispatcher.Dispatch(WorkItem, ParallelExecutionStrategy)
         1 NUnit.Framework.Internal.Execution.ParallelWorkItemDispatcher.Dispatch(WorkItem)
         1 NUnit.Framework.Internal.Execution.CompositeWorkItem.RunChildren()
         1 NUnit.Framework.Internal.Execution.CompositeWorkItem.PerformWork()
         1 NUnit.Framework.Internal.Execution.WorkItem.RunOnCurrentThread()
         1 NUnit.Framework.Internal.Execution.WorkItem.Execute()
         1 NUnit.Framework.Internal.Execution.TestWorker.TestWorkerThreadProc()
      ~~~~ 2cc437
         1 ARMeilleure.Translation.TranslatorQueue.TryDequeue(RejitRequest ByRef)
         1 ARMeilleure.Translation.Translator.BackgroundTranslate()
    3 System.Threading.ExecutionContext.RunInternal(ExecutionContext, ContextCallback, Object)


==> 14 threads with 8 roots
```
